"""ART-026. Ejecutar con Blender -b -P art/blender/scripts/companions.py."""
import json
from pathlib import Path
from math import radians, pi, sin, cos
import bpy
from mathutils import Vector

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

def piece(name,c,x,y,z,w,h,d,a=0,shape='b',style=''):
    if not style and c in (gold,brass):
        style='m'
    if name!='Peana':
        catalog[k].append(['r' if name in ('Cabeza','Caja','Visor') else shape,c,style,*[round(v,3) for v in (x,y,z,w,h,d,a)]])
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
    o.scale=(w,h,d) if shape=='c' else (w,d,h)
    bpy.ops.object.transform_apply(location=False,rotation=False,scale=True)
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
    for angle in range(0,180,30):
        piece('Rueda',brass,0,.08,.65,.115,1.02,.1,angle)
    for z,r,c in [(.71,.85,gold),(.76,.715,ink),(.8,.55,light),(.83,.44,coat)]:
        piece('Rotor',c,0,.08,z,r,r,.06,shape='c',style='n' if c==light and rare else '')
    piece('Rubí',light,0,.08,.88,.21,.21,.1,45,style='n' if rare else '')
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
            piece('Llave',gold,s*.135,1.31,.26,.32,.32,.12,shape='c')
            piece('Centro',brass,s*.135,1.31,.26,.14,.14,.14,shape='c')
        if k=='titan':
            piece('Hombrera',gold,s*.86,.02,.08,.47,.52,.76,s*12)
            piece('Puño',coat,s*.98,-.36,-.08,.47,.48,.66)
            piece('Núcleo',light,s*.98,-.35,-.43,.23,.23,.06,shape='c',style='n')
        if wing:
            for j in range(3):
                tilt=38-j*13
                reach=.51-.055*j
                x=1.15-.08*j+reach*cos(radians(tilt))
                y=.49-.31*j+reach*sin(radians(tilt))
                piece('Punta',light if j!=2 else gold,s*x,y,.21,.225,.225,.225,s*(tilt+45),style='n' if rare and j==1 else '')
                piece('Filete',gold,s*(1.15-.08*j),.49-.31*j,.057,1.04-.11*j,.05,.04,s*tilt)
                piece('Pluma',gold if j==0 else light if j==1 else coat,
                      s*(1.15-.08*j),.49-.31*j,.21,1.1-.11*j,.23,.28,s*(38-j*13))
            piece('Eje',brass,s*.89,.27,-.01,.44,.44,.2,shape='c')
            piece('Gema',light,s*.89,.27,-.14,.22,.22,.12,45,style='n')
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
        piece('Cristal',light,0,.95,-.81,.23,.23,.08,45,style='n')
    if k in ('chronolord','phoenix','titan'):
        piece('Halo',gold,0,1.52,.08,1.08,.075,1.08,shape='p')
        piece('Halo',light,0,1.56,.08,.85,.05,.85,shape='p',style='n')
        piece('Núcleo',ink,0,1.591,.08,.63,.025,.63,shape='p')
    if k=='chronolord':
        for s in (-1,1):
            piece('Orbe',ice,s*.98,.01,0,.36,.36,.36,shape='s',style='n')
    for a in (0,45,90,135):
        piece('Dientes',brass,0,-.32,-.695,.155,.76,.095,a)
    piece('Bisel',gold,0,-.32,-.758,.66,.66,.14,shape='c')
    piece('Esfera',light if rare else milk,0,-.32,-.836,.525,.525,.036,shape='c')
    for a in (-1,1):
        piece('Aguja',ink,a*.062,-.26,-.867,.044,.2,.04,-a*46)
    for j in range(4):
        a=j*pi/2
        piece('Hora',brass,.216*sin(a),-.32+.216*cos(a),-.866,.03,.066,.027,-90*j)
    piece('Pivote',brass,0,-.32,-.9,.09,.09,.035,shape='c')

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
