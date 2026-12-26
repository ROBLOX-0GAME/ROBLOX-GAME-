"""ART-029. Desde la raíz ejecutar blender -b -P art/blender/scripts/rewards.py."""
from pathlib import Path
import json
from math import pi, sin, cos, radians
import bpy as b
from mathutils import Vector

root = Path(__file__).resolve().parents[3]
client = root/'game/src/StarterPlayer/StarterPlayerScripts/Client/Showcase.client.luau'
source = root/'art/blender/fuentes/MascotasRelojeras.blend'
b.ops.wm.read_factory_settings(use_empty=True)
b.context.preferences.filepaths.save_version = 0
scene = b.context.scene
palette = dict(ink='102443', ocean='1B4161', brass='C57838', gold='F4BA4C',
               ivory='FFF1CC', glow='8DFBFF', accent='098D8F', dark='133B5D',
               glass='59D8D5', oak='7A3B28', berry='E64F53')
models, mats = {}, {}
# Reutilizar los mismos perfiles del Criadero. Exportar en coordenadas de Roblox.
with b.data.libraries.load(str(source)) as (src,dst):
    dst.meshes = ['gear','ring','gem','quill','soft','r']
shapes = {m.name:m for m in dst.meshes}
for m in shapes.values():
    m.materials.clear()
for kind in ('box','coin','orb'):
    if kind=='box':
        b.ops.mesh.primitive_cube_add(size=1)
    elif kind=='orb':
        b.ops.mesh.primitive_uv_sphere_add(radius=.5,segments=20,ring_count=12)
    else:
        b.ops.mesh.primitive_cylinder_add(vertices=36,radius=.5,depth=1)
    obj=b.context.object
    shapes[kind]=obj.data
    b.data.objects.remove(obj,do_unlink=True)

def start(name):
    global rows
    models[name]=rows=[]

def p(kind,tone,x,y,z,w,h,d,a=0):
    rows.append([kind,tone,*[round(v,3) for v in (x,y,z,w,h,d,a)]])

def disk(tone,x,y,z,r,d=.18):
    p('coin',tone,x,y,z,r,r,d)

# Piezas independientes para animar cada articulación en el visor.
start('base')
disk('brass',0,0,0,3.23,.46)
disk('ink',0,0,-.25,3.04,.15)
p('ring','gold',0,0,-.36,3.04,3.04,.09)
disk('dark',0,0,-.42,2.76,.08)
for j in range(12):
    a=pi*j/6
    p('soft','ivory',1.24*sin(a),1.24*cos(a),-.51,.058,.2,.055,-30*j)
for j in (-1,1):
    p('soft','gold',j*.33,.29,-.63,.1,.98,.09,-48*j)
p('gem','glow',0,0,-.72,.31,.31,.16)
start('gear')
p('gear','gold',0,0,0,1,1,.12)
for j in range(3):
    p('soft','brass',0,0,0,.072,.75,.074,60*j)
disk('ink',0,0,-.06,.3,.14)
p('gem','glow',0,0,-.16,.2,.2,.11)
start('rotor')
p('ring','gold',0,0,0,2,2,.08)
disk('ink',0,0,-.06,1.81,.08)
for j in range(-3,4):
    a=j*pi/8
    p('soft','accent',.69*sin(a),-.69*cos(a),-.16,.29,.33,.095,22.5*j)
p('quill','gold',0,0,-.2,.22,1.66,.07)
disk('brass',0,0,-.26,.42,.15)
p('gem','glow',0,0,-.36,.34,.34,.14)
for side in (-1,1):
    start('top' if side>0 else 'bottom')
    p('r','accent',0,side*.65,0,2.2,1.26,1.89)
    p('soft','gold',0,side*.12,0,2.27,.16,1.98)
    p('soft','ink',0,side*.245,0,2.23,.11,1.95)
    for i in (-1,1):
        p('quill','gold',i*.52,side*.64,-.954,.87,.105,.068,side*i*36)
    if side>0:
        p('ring','gold',0,1.39,0,.59,.59,.21)
start('lock')
p('gear','gold',0,0,-1.04,1.04,1.04,.16)
disk('ink',0,0,-1.16,.72,.12)
p('gem','glow',0,0,-1.27,.41,.55,.26)
# Lámina de revisión en Blender.
def show(key,ox,oz,accent='098D8F'):
    for kind,tone,x,y,z,w,h,d,a in models[key]:
        col=accent if tone=='accent' else palette[tone]
        if col not in mats:
            mat=b.data.materials.new(col)
            rgb=tuple((channel/255)**2.2 for channel in bytes.fromhex(col))
            mat.diffuse_color=(*rgb,1)
            shader=mat.node_tree.nodes.get('Principled BSDF').inputs
            shader['Base Color'].default_value=(*rgb,1)
            shader['Roughness'].default_value=.32
            if tone in ('gold','brass'):
                shader['Metallic'].default_value=.51
            if tone=='glow':
                shader['Emission Color'].default_value=(*rgb,1)
                shader['Emission Strength'].default_value=2
            mats[col]=mat
        mesh=shapes[kind]
        o=b.data.objects.new(key,mesh)
        scene.collection.objects.link(o)
        o.location=(x+ox,z+oz,y)
        if kind=='coin':
            o.rotation_euler.x=pi/2
            o.scale=(w,h,d)
        else:
            o.scale=(w,d,h)
        o.rotation_euler.y=-radians(a)
        if not mesh.materials:
            mesh.materials.append(mats[col])
        o.material_slots[0].link='OBJECT'
        o.material_slots[0].material=mats[col]


for key in ('top','bottom','lock'):
    show(key,-3.68,0,'7448C3')
show('base',3.62,0)
for key,x,y in [('rotor',0,.42),('gear',-.61,-.91),('gear',.36,-.91)]:
    pivot=b.data.objects.new(key+'_pivot',None)
    scene.collection.objects.link(pivot)
    pivot.location=(x,0,y)
    before=set(scene.objects)
    show(key,0,0)
    for o in set(scene.objects)-before:
        o.parent=pivot
    pivot.keyframe_insert(data_path="rotation_euler",frame=1)
    pivot.rotation_euler.y=2*pi if x<=0 else -2*pi
    pivot.keyframe_insert(data_path="rotation_euler",frame=121)
scene.frame_end=120
scene.frame_set(1)
b.ops.object.camera_add(location=(1,-22,4))
scene.camera=b.context.object
scene.camera.rotation_euler=(Vector((0,0,0))-scene.camera.location).to_track_quat('-Z','Y').to_euler()
scene.camera.data.type='ORTHO'
scene.camera.data.ortho_scale=11.7
scene.world=b.data.worlds.new('Noche')
if scene.world.node_tree:
    scene.world.node_tree.nodes['Background'].inputs[0].default_value=(.008,.022,.056,1)
for x,y,z,power,color in [(-4,-5,7,680,(1,.84,.69)),(6,-3,4,470,(.71,.87,1)),(0,4,6,450,(.6,.8,1))]:
    b.ops.object.light_add(type='AREA',location=(x,y,z))
    lamp=b.context.object
    lamp.data.energy=power
    lamp.data.size=5
    lamp.data.color=color
    lamp.rotation_euler=(Vector((x*.5,0,0))-lamp.location).to_track_quat('-Z','Y').to_euler()
scene.render.engine='CYCLES'
scene.cycles.samples=8
scene.cycles.use_denoising=True
scene.render.resolution_x=1800
scene.render.resolution_y=720
scene.render.resolution_percentage=100
scene.render.filepath=str(root/'art/referencias/RelojeriaEnMovimiento.png')
scene.view_settings.look='AgX - Medium High Contrast'
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/RelojeriaEnMovimiento.blend'),compress=True)
before,rest=client.read_text(encoding='utf-8').split('[==[',1)
after=rest.split(']==]',1)[1]
data=dict(palette=palette,models=models)
client.write_text(before+'[==['+json.dumps(data,separators=(',',':'))+']==]'+after,encoding='utf-8')
b.ops.render.render(write_still=True)
