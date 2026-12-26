"""ART-027. Ejecutar con Blender -b -P art/blender/scripts/companions.py."""
import json
from pathlib import Path
from math import radians, pi, sin, cos
import bpy
import bmesh
from mathutils import Vector, Matrix

root = Path(__file__).resolve().parents[3]
client = root / 'game/src/StarterPlayer/StarterPlayerScripts/Client/Companions.client.luau'
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.context.preferences.filepaths.save_version = 0
scene = bpy.context.scene
gold, brass, milk, ink, ice = 'FFBC43','BD6929','FFF0C4','24162D','53F9FF'
pets = dict(mouse=('92838C','FF9F95'),cat=('E89333','FFE46F'),fox=('E75B26','64E8CB'),
            hawk=('296FBA','75EAFF'),dragon=('572798','58FFFF'),phoenix=('B72045','FF8136'),
            titan=('204271','39F4FF'),chronolord=('302064','7FFFE7'),supreme=('E89424','FF94DA'))
mats, catalog = {}, {}

def material(color, style):
    if (color,style) not in mats:
        m = bpy.data.materials.new(color+style)
        rgb = tuple((v/255)**2.2 for v in bytes.fromhex(color))
        m.diffuse_color = (*rgb,1)
        inputs = m.node_tree.nodes['Principled BSDF'].inputs
        inputs['Base Color'].default_value = (*rgb,1)
        inputs['Metallic'].default_value = .53 if style=='m' else .04
        inputs['Roughness'].default_value = .3
        if style=='n':
            inputs['Emission Color'].default_value = (*rgb,1)
            inputs['Emission Strength'].default_value = 2
        mats[color,style] = m
    return mats[color,style]

# Prototipos unitarios compartidos entre el archivo .blend y las mallas de Studio.
def prototype(key, vertices, faces, smooth=False):
    mesh = bpy.data.meshes.new(key)
    mesh.from_pydata(vertices, [], faces)
    bm = bmesh.new()
    bm.from_mesh(mesh)
    bmesh.ops.recalc_face_normals(bm, faces=list(bm.faces))
    bm.normal_update()
    if key in ('r','soft'):
        bmesh.ops.bevel(bm, geom=list(bm.edges)+list(bm.verts), offset=.21 if key=='r' else .11,
                        segments=3, affect='EDGES')
    bmesh.ops.recalc_face_normals(bm, faces=list(bm.faces))
    assert all(e.is_manifold for e in bm.edges)
    bm.to_mesh(mesh)
    bm.free()
    mesh.update()
    mesh.calc_loop_triangles()
    for f in mesh.polygons:
        f.use_smooth = smooth
    def xyz(v):
        return [round(n,4) for n in (v.x,v.z,v.y)]
    # La permutación de los ejes Y y Z invierte el sentido de las caras.
    templates[key] = mesh
    geometry[key] = dict(v=[xyz(v.co) for v in mesh.vertices],
                         n=[xyz(v.normal) for v in mesh.vertices] if smooth else [],
                         t=[[a+1,c+1,b+1] for a,b,c in (f.vertices for f in mesh.loop_triangles)])

templates, geometry = {}, {}
for key in ('r','soft'):
    prototype(key,[(x,y,z) for z in (-.5,.5) for y in (-.5,.5) for x in (-.5,.5)],
              [(0,1,3,2),(4,5,7,6),(0,1,5,4),(1,3,7,5),(2,3,7,6),(0,2,6,4)],True)

for key in ('ring','halo','gear'):
    teeth = key=='gear'
    points, faces = [], []
    count = 48 if teeth else 32
    for j in range(count):
        angle=2*pi*j/count
        outer=.5 if not teeth or j%4 in (1,2) else .403
        inner=.31 if teeth or key=='ring' else .448
        for radius,depth in [(outer,-.5),(outer,.5),(inner,.5),(inner,-.5)]:
            u,v=radius*cos(angle),radius*sin(angle)
            points.append((u,v,depth) if key=='halo' else (u,depth,v))
        for n in range(4):
            a,b=j*4,((j+1)%count)*4
            faces.append((a+n,b+n,b+(n+1)%4,a+(n+1)%4))
    prototype(key,points,faces)

# Cristal tallado, con una arista central a ambos lados.
for key,profile in [('quill',[(-.5,0),(-.28,.45),(.21,.5),(.5,0),(.21,-.5),(-.28,-.45)]),
                    ('gem',[(.5,0),(0,.5),(-.5,0),(0,-.5)])]:
    n=len(profile)
    prototype(key,[(x,0,z) for x,z in profile]+[(0,-.5,0),(0,.5,0)],
              [(j,(j+1)%n,i) for j in range(n) for i in (n,n+1)])
catalog['_geometry']=geometry

def piece(name,c,x,y,z,w,h,d,a=0,shape='b',style=''):
    if not style and c in (gold,brass):
        style='m'
    if name in ('Cabeza','Caja','Visor'):
        shape='r'
    elif name in ('Pata','Puño','Hombrera','Ceja','Hocico','Cola','Oreja','Interior','Corona') and shape=='b':
        shape='soft'
    if name!='Peana':
        key = 'second' if name == 'Segundero' else shape
        catalog[k].append([key,c,style,*[round(v,3) for v in (x,y,z,w,h,d,a)]])
    if shape in templates:
        o=bpy.data.objects.new(name,templates[shape])
        scene.collection.objects.link(o)
        o.parent=group
        o.location=(x,z,y)
        o.scale=(w,d,h)
        o.rotation_euler.y=-radians(a)
        if not o.data.materials:
            o.data.materials.append(material(c,style))
        o.material_slots[0].link='OBJECT'
        o.material_slots[0].material=material(c,style)
        return
    mesh = bpy.ops.mesh
    if shape=='s':
        mesh.primitive_uv_sphere_add(segments=20,ring_count=12,radius=.5)
    elif shape in ('c','p'):
        mesh.primitive_cylinder_add(vertices=40,radius=.5,depth=1)
    else:
        mesh.primitive_cube_add(size=1)
    o=bpy.context.object
    o.name=name
    o.parent=group
    o.location=(x,z,y)
    dims=(w,h,d) if shape=='c' else (w,d,h)
    o.data.transform(Matrix.Diagonal((*dims,1)))
    o.rotation_euler=(pi/2 if shape=='c' else 0,-radians(a),0)
    if shape!='s':
        bevel=o.modifiers.new('Bisel','BEVEL')
        bevel.width=min(w,h,d)*(.19 if shape=='b' else .09)
        bevel.segments=4
        o.modifiers.new('Normales','WEIGHTED_NORMAL')
    else:
        for f in o.data.polygons:
            f.use_smooth=True
    o.data.materials.append(material(c,style))

for i,(k,(coat,light)) in enumerate(pets.items()):
    group=bpy.data.objects.new(k,None)
    scene.collection.objects.link(group)
    group.location=((i%3-1)*3.85,0,(1-i//3)*3.16)
    group.rotation_euler.z=.22
    catalog[k]=[]
    bird=k in ('hawk','phoenix')
    wing=bird or k in ('dragon','supreme')
    rare=i>=4
    for y,w,c in [(-.98,2.59,brass),(-.89,2.69,gold),(-.8,2.5,'233253'),(-.74,2.23,light),(-.7,2.08,'374169')]:
        piece('Peana',c,0,y,0,w,.09,w,shape='p',style='n' if c==light else '')
    piece('Caja',coat,0,-.13,.1,1.18,1,1.02)
    piece('Cabeza',coat,0,.39,-.14,1.47,1.18,1.18)
    # Mecanismo dorsal visible mientras el jugador avanza.
    piece('Rueda',brass,0,.08,.65,1.06,1.06,.11,shape='gear')
    for z,r,c in [(.71,.85,gold),(.76,.715,ink),(.8,.55,light),(.83,.44,coat)]:
        piece('Rotor',c,0,.08,z,r,r,.06,shape='c',style='n' if c==light and rare else '')
    piece('Rubí',light,0,.08,.88,.29,.29,.16,shape='gem',style='n' if rare else '')
    if rare:
        for s in (-1,1):
            piece('Filigrana',gold,s*.36,.54,.475,.78,.085,.09,s*32,'quill')
            piece('Engaste',light,s*.5,.64,.51,.12,.15,.09,shape='gem',style='n')
    if k in ('titan','chronolord'):
        piece('Visor',ink,0,.43,-.72,1.21,.63,.16)
    for s in (-1,1):
        foot=gold if rare or bird else coat
        piece('Pata',foot,s*.39,-.49,-.24,.38,.33,.54)
        piece('Zarpa',foot,s*.39,-.53,-.46,.41,.29,.42,shape='s')
        piece('Tobillera',brass,s*.39,-.415,-.25,.405,.073,.56)
        piece('Remache',gold,s*.72,.34,-.12,.105,.32,.32,shape='s')
        if k=='dragon':
            piece('Cuerno',gold,s*.69,1.1,.08,.18,.62,.19,-s*28)
            piece('Colmillo',milk,s*.27,-.015,-.895,.09,.17,.1,s*8)
        if k in ('hawk','phoenix'):
            piece('Penacho',light,s*.14,1.02,0,.16,.45,.24,-s*28)
        if i<3:
            piece('Peca',brass,s*.2,.18,-.845,.038,.038,.025,shape='s')
        if k=='chronolord':
            for j in range(6):
                a=(j+.5)*pi/6
                piece('Órbita',gold,s*1.11*sin(a),.39+1.11*cos(a),.45,.07,.61,.08,-s*(j+.5)*30+90)
                piece('Índice',light,s*1.1*sin(a),.39+1.1*cos(a),.38,.07,.18,.07,-s*(j+.5)*30,style='n')
        if k=='mouse':
            for z,c,r in [(-.13,coat,.72),(-.25,light,.52)]:
                piece('Oreja',c,s*.61,.94,z,r,r,.22,shape='c')
        if k in ('cat','fox','dragon'):
            piece('Oreja',coat,s*.52,.95,-.19,.51,.54,.38,s*32)
            piece('Interior',light,s*.52,.99,-.39,.29,.33,.05,s*32)
        if k in ('cat','fox'):
            piece('Bigote',milk,s*.59,.23,-.74,.27,.045,.04,s*12)
        if i<3:
            piece('Llave',gold,s*.135,1.31,.26,.33,.33,.11,shape='ring')
        if k=='titan':
            piece('Hombrera',gold,s*.86,.02,.08,.47,.52,.76,s*12)
            piece('Puño',coat,s*.98,-.36,-.08,.47,.48,.66)
            piece('Núcleo',light,s*.98,-.35,-.43,.23,.23,.06,shape='c',style='n')
        if wing:
            for j in range(3):
                tilt=38-j*13
                length=1.28-.13*j
                pos=(s*(1.17-.08*j),.5-.32*j)
                hue=light if j==1 else coat if j==2 else gold
                piece('Pluma',hue,*pos,.21,length,.33,.27,s*tilt,'quill')
                piece('Incrustación',light if j!=1 else gold,*pos,.10,length*.85,.105,.115,
                      s*tilt,'quill','n' if rare and j!=1 else '')
                piece('Nervio',gold,*pos,.33,length*.89,.085,.09,s*tilt,'quill')
            piece('Eje',gold,s*.89,.27,-.01,.59,.59,.17,shape='gear')
            piece('Caja de eje',brass,s*.89,.27,-.09,.4,.4,.15,shape='c')
            piece('Gema',light,s*.89,.27,-.19,.31,.31,.17,shape='gem',style='n')
        if rare or bird:
            piece('Ceja',gold,s*.39,.77,-.76,.64,.12,.15,s*21)
        if rare:
            piece('Corona',gold,s*.42,1.11,.04,.17,.57,.23,s*29)
        eyeZ=-.83 if k in ('titan','chronolord') else -.75
        piece('Ojo',light if rare else ink,s*.35,.44,eyeZ,.22,.29,.12,
              -s*12,'b' if k=='titan' else 's','n' if rare else '')
        piece('Reflejo','FFFFFF',s*.35-.028,.5,eyeZ-.053,.074,.082,.04,shape='s')
        if not rare:
            piece('Mejilla','FF8879',s*.48,.24,-.738,.18,.072,.04,shape='s')
    if i<3:
        piece('Cuerda',brass,0,1.11,.26,.105,.36,.1)
    if k=='fox':
        piece('Cola',coat,.82,-.02,.42,.43,.94,.45,-34)
        piece('Punta',milk,1.1,.38,.42,.4,.3,.42,-34)
    if bird:
        piece('Pico',gold,0,.24,-.8,.24,.24,.34,45)
    elif k=='dragon':
        piece('Hocico','804AC0',0,.14,-.8,.78,.31,.33)
        for s in (-1,1):
            piece('Nariz',ink,s*.19,.19,-.97,.08,.09,.04,shape='s')
    elif i<3:
        for s in (-1,1):
            piece('Hocico',milk,s*.105,.185,-.762,.32,.25,.18,shape='s')
        piece('Nariz',ink,0,.267,-.86,.17,.12,.11,shape='s')
    if rare:
        piece('Diadema',gold,0,.95,-.74,.39,.39,.12,45)
        piece('Cristal',light,0,.95,-.81,.32,.32,.14,shape='gem',style='n')
    if k in ('chronolord','phoenix','titan'):
        piece('Halo',gold,0,1.52,.08,1.08,.065,1.08,shape='halo')
        piece('Halo',light,0,1.54,.08,.84,.038,.84,shape='halo',style='n')
    if k=='chronolord':
        for s in (-1,1):
            piece('Orbe',ice,s*.98,.01,0,.36,.36,.36,shape='s',style='n')
    piece('Dientes',brass,0,-.32,-.695,.8,.8,.1,shape='gear')
    piece('Bisel',gold,0,-.32,-.758,.66,.66,.14,shape='c')
    piece('Esfera',light if rare else milk,0,-.32,-.836,.525,.525,.036,shape='c')
    for a in (-1,1):
        piece('Aguja',ink,a*.062,-.26,-.867,.044,.2,.04,-a*46)
    for j in range(4):
        a=j*pi/2
        piece('Hora',brass,.216*sin(a),-.32+.216*cos(a),-.866,.03,.066,.027,-90*j)
    piece('Pivote',brass,0,-.32,-.9,.09,.09,.035,shape='c')

# Vitrina en coordenadas locales de Mostrador. Se edita aparte de la lámina.
k='_stand'
catalog[k]=[]
group=bpy.data.objects.new('Vitrina del Criadero',None)
scene.collection.objects.link(group)
group.location=(19,0,0)
navy,blue,rim='122044','203B68','F7BC52'
piece('Panel',navy,0,0,-4.66,13.9,4.82,.17,shape='soft')
piece('Terciopelo',navy,0,2.74,-1.6,14.8,9.2,.16)
piece('Repisa',blue,0,2.77,-3.18,13.95,.18,3.45)
piece('Labio',rim,0,2.76,-4.92,13.96,.12,.075)
for y,c,h in [(-2.18,rim,.12),(-1.97,blue,.19),(2.05,rim,.085),(2.28,blue,.29),(2.52,rim,.15)]:
    piece('Moldura',c,0,y,-4.81,13.97,h,.19)
for s in (-1,1):
    piece('Borde',rim,6.65*s,0,-4.8,.105,4.26,.1)
    piece('Lateral',blue,6.88*s,0,-4.55,.28,4.72,.75,shape='soft')
    for y in (-1.58,1.58):
        piece('Remate',gold,s*6.63,y,-4.94,.42,.42,.16,shape='gem')
    piece('Línea',rim,s*3.68,0,-4.815,4.55,.082,.12)
    for j in range(3):
        piece('Destello',ice if j==0 else gold,s*(2.18+j*.52),0,-4.92,
              .39-j*.06,.76-j*.16,.15,shape='gem',style='n' if j==0 else 'm')
    for j in range(2):
        x=s*(4.88+j*.92)
        y=.28 if j==0 else -.36
        r=1.5-j*.43
        piece('Engranaje',brass if j==0 else rim,x,y,-4.96,r,r,.12,j*15,'gear')
        piece('Centro',blue,x,y,-4.98,r*.58,r*.58,.12,shape='c')
        piece('Piedra',gold,x,y,-5.08,.34,.34,.17,shape='gem')
for j in (-1,0,1):
    x=j*4.25
    piece('Medallón',blue,x,3.98,-1.72,3.75,3.75,.08,shape='c')
    piece('Roseta','D89741',x,3.98,-1.79,3.47,3.47,.07,shape='gear')
    piece('Cielo',navy,x,3.98,-1.86,2.97,2.97,.08,shape='c')
    for side in (-1,1):
        piece('Estrella',milk,x+side*1.24,4.42,-1.95,.095,.25,.06,shape='gem',style='n')
piece('Corona dentada',gold,0,0,-4.93,3.55,3.55,.18,shape='gear')
for z,c,r in [(-5.01,rim,2.97),(-5.09,blue,2.75),(-5.15,navy,2.21)]:
    piece('Reloj',c,0,0,z,r,r,.12,shape='c')
for i in range(12):
    a=i*pi/6
    piece('Marca',milk,1.21*sin(a),1.21*cos(a),-5.19,.072,.2,.045,-30*i)
for s in (-1,1):
    piece('Minutero',gold,.34*s,.27,-5.24,.107,.99,.085,-52*s)
piece('Segundero',ice,0,.42,-5.30,.035,1.23,.035,style='n')
piece('Eje',ice,0,0,-5.36,.38,.38,.16,shape='gem',style='n')

def aim(obj):
    obj.rotation_euler=(Vector((0,0,.2))-obj.location).to_track_quat('-Z','Y').to_euler()

bpy.ops.object.camera_add(location=(0,-29,5.5))
scene.camera=bpy.context.object
aim(scene.camera)
scene.camera.data.type='ORTHO'
scene.camera.data.ortho_scale=11.85
for loc,power,color in [((-5,-7,7),1300,(1,.84,.67)),((6,-6,2),900,(.6,.78,1)),((1,3,6),1700,(.6,.76,1)),((-3,-5,-4),470,(1,.85,.72))]:
    bpy.ops.object.light_add(type='AREA',location=loc)
    lamp=bpy.context.object
    lamp.data.energy=power
    lamp.data.color=color
    lamp.data.size=5
    aim(lamp)
scene.world=bpy.data.worlds.new('Azul noche')
scene.world.color=(.014,.025,.067)
bg=scene.world.node_tree.nodes.get('Background') if scene.world.node_tree else None
if bg:
    bg.inputs[0].default_value=(.009,.022,.064,1)
scene.render.engine='CYCLES'
scene.cycles.samples=10
scene.cycles.use_denoising=True
scene.render.resolution_x=1400
scene.render.resolution_y=1220
scene.render.resolution_percentage=100
scene.render.filepath=str(root/'art/referencias/MascotasRelojeras.png')
scene.view_settings.view_transform='AgX'
scene.view_settings.look='AgX - Medium High Contrast'
bpy.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/MascotasRelojeras.blend'),compress=True)
source=client.read_text(encoding='utf-8')
before,rest=source.split('[==[',1)
after=rest.split(']==]',1)[1]
client.write_text(before+'[==['+json.dumps(catalog,separators=(',',':'))+']==]'+after,encoding='utf-8')
bpy.ops.render.render(write_still=True)
