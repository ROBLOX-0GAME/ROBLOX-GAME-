"""Blender 5.3 -b -t 6 -P collection.py. Misma geometría en Blender y ViewportFrame."""
import bpy as b, math as m, re, json
from pathlib import Path
root=Path(__file__).resolve().parents[3]
out=root/'art/export/collection'
out.mkdir(exist_ok=True,parents=True)
b.ops.wm.read_factory_settings(use_empty=True)
source=(root/'game/src/ReplicatedStorage/Shared/GameData.luau').read_text(encoding='utf8')
ids=re.findall(r'"(\w+)"',re.search(r'GameData.WatchOrder = \{([^}]+)',source)[1])
assert len(ids)==18
faces='34213a 0a354a 16264a 203938 541c37 221b37 0a1638 104042 612c28 19334b 383169 064744 261d3e 501d30 123952 281942 432518 13133f'.split()
metals='f5ad4c b9d5e7 fcb071 f8d075 f5bd77 ece4b2 b2deff ffbc73 f69862 e0e5fa e9c380 97e8d8 fddb89 ef7760 5ecdef ecb1ff ffc04f ffd590'.split()
accents='59efe3 ffc869 ff7355 77ffc6 ff7689 6affeb 87baff a3ffc5 ffe4be ff854c 9cdeff 7bf9ff bc95ff ffcd7c 98fff8 f078cd ff8067 6aeaff'.split()
mats={}
def material(hex,metal):
    if (hex,metal) not in mats:
        mat=b.data.materials.new(hex)
        mat.diffuse_color=tuple((v/255)**2.2 for v in bytes.fromhex(hex))+(1,)
        mat.metallic=.62 if metal else .08
        mat.roughness=.29 if metal else .43
        mat.use_nodes=True
        shader=mat.node_tree.nodes.get('Principled BSDF')
        for field,value in [('Base Color',mat.diffuse_color),('Metallic',mat.metallic),('Roughness',mat.roughness)]:
            shader.inputs[field].default_value=value
        mats[hex,metal]=mat
    return mats[hex,metal]
assets={}
for i,key in enumerate(ids):
    coll=b.data.collections.new(key)
    b.context.scene.collection.children.link(coll)
    anchor=b.data.objects.new(key,None)
    coll.objects.link(anchor)
    anchor.location=((i%6-2.5)*4.2,(1-i//6)*5,0)
    face,gold,ice=faces[i],metals[i],accents[i]
    base='10152b'
    rows=assets[key]=[]
    def piece(group,col,x,y,z,w,h,d,angle=0,disc=False):
        if disc:b.ops.mesh.primitive_cylinder_add(vertices=48,radius=w/2,depth=d)
        else:b.ops.mesh.primitive_cube_add(size=1)
        ob=b.context.object
        for c in list(ob.users_collection):c.objects.unlink(ob)
        coll.objects.link(ob)
        ob.parent=anchor
        ob.name=group
        ob.location=(x,y,z)
        ob.rotation_euler.z=angle
        if not disc:
            for v in ob.data.vertices:v.co.x*=w;v.co.y*=h;v.co.z*=d
        bevel=ob.modifiers.new("Bisel",'BEVEL')
        bevel.width=min(.045,min(w,h,d)*.24)
        bevel.segments=2
        ob.data.materials.append(material(col,col==gold))
        rows.append([group,col,*[round(v,5) for v in (x,y,z,w,h,d,angle)],int(disc)])
    def ring(g,col,x,y,z,r,d):
        piece(g,col,x,y,z,r,r,d,disc=True)
    for s in (-1,1):
        if i==0:
            if s==1:
                ring('Caja',gold,0,1.55,0,.63,.15)
                ring('Caja',base,0,1.55,.09,.42,.08)
        else:
            for j in range(3):
                piece('Caja',base,0,s*(1.36+j*.26),0,1.37-j*.08,.247,.21)
                piece('Caja',gold if i%3 else face,0,s*(1.36+j*.26),.12,.65-j*.04,.21,.08)
    piece('Caja',gold,1.41,0,0,.32,.45,.32)
    square=i in (7,8,14)
    for z,r,color in [(0,2.83,gold),(.15,2.61,base),(.21,2.48,gold)]:
        piece('Caja',color,0,0,z,r,r,.19,disc=not square)
    ring('Esfera',face,0,0,.29,2.35,.11)
    for j in range(12):
        a=m.tau*j/12
        major=j%3==0
        piece('Esfera',ice if major else gold,-1.02*m.sin(a),1.02*m.cos(a),.377,.115 if major else .057,.21 if major else .123,.053,a)
    for j in range(1+i%3):
        a=m.pi+j*m.tau/3
        x,y=-.61*m.sin(a),.61*m.cos(a)
        ring('Calibre',gold,x,y,.37,.51,.065)
        ring('Calibre',base,x,y,.405,.425,.04)
        for k in range(6):
            u=k*m.tau/6+i
            piece('Calibre',ice,x+.159*m.cos(u),y+.159*m.sin(u),.436,.036,.071,.024,u-m.pi/2)
        ring('Calibre',gold,x,y,.445,.125,.04)
    for a,l,w,z,col in [(.94,.65,.11,.49,'fff5df'),(-1.03,.87,.082,.55,'fff5df'),(2+i*.23,.96,.035,.61,ice)]:
        piece('Manecillas',col,-l*m.sin(a)/2,l*m.cos(a)/2,z,w,l,.052,a)
    ring('Manecillas',gold,0,0,.68,.24,.09)
    ring('Manecillas',ice,0,0,.74,.115,.05)
assert all(len({p[0] for p in rows})==4 for rows in assets.values())
(out/'catalog.json').write_text(json.dumps(assets,indent=None),encoding='utf8')
lua=['-- Generado por art/blender/scripts/collection.py','return {']
for key,rows in assets.items():
    lua.append('\t'+key+' = {')
    for row in rows:lua.append('\t\t{'+json.dumps(row,ensure_ascii=False)[1:-1]+'},')
    lua.append('\t},')
(root/'game/src/StarterPlayer/StarterPlayerScripts/Client/WatchCollection.luau').write_text('\n'.join(lua+['}'])+'\n',encoding='utf8')
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/Collection.blend'),compress=True)
