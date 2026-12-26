"""ART-028. Desde la raíz ejecutar blender -b -P art/blender/scripts/world_finish.py."""
from pathlib import Path
import json
from math import pi, sin, cos, radians
import bpy as b
from mathutils import Vector

root = Path(__file__).resolve().parents[3]
client = root/'game/src/StarterPlayer/StarterPlayerScripts/Client/City.client.luau'
source = root/'art/blender/fuentes/MascotasRelojeras.blend'
b.ops.wm.read_factory_settings(use_empty=True)
b.context.preferences.filepaths.save_version = 0
scene = b.context.scene
palette = dict(ink='102443', ocean='1B4161', brass='C57838', gold='F4BA4C',
               ivory='FFF1CC', glow='8DFBFF', accent='098D8F', dark='133B5D',
               glass='59D8D5', oak='7A3B28', berry='E64F53')
geometry, models, mats = {}, {}, {}
# Reutilizar los mismos perfiles del Criadero. Exportar en coordenadas de Roblox.
with b.data.libraries.load(str(source)) as (src,dst):
    dst.meshes = ['gear','ring','gem','quill','soft','r']
shapes = {m.name:m for m in dst.meshes}
def xyz(v):
    return [round(q,4) for q in (v.x,v.z,v.y)]
for key,m in shapes.items():
    m.materials.clear()
    m.calc_loop_triangles()
    geometry[key] = dict(v=[xyz(v.co) for v in m.vertices],
                         n=[xyz(v.normal) for v in m.vertices] if key in ('r','soft') else [],
                         t=[[a+1,c+1,b+1] for a,b,c in (f.vertices for f in m.loop_triangles)])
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

def seal(x,y,z,r,clock=False):
    p('gear','gold',x,y,z,r,r,.28)
    disk('brass',x,y,z-.13,r*.81)
    disk('ink',x,y,z-.24,r*.73)
    if clock:
        for j in range(12):
            a=pi*j/6
            p('box','ivory',x+.31*r*sin(a),y+.31*r*cos(a),z-.36,r*.021,r*.072,.08,-30*j)
        for s in (-1,1):
            p('quill','gold',x+s*r*.097,y+r*.075,z-.42,r*.32,r*.052,.14,s*38)
        p('gem','glow',x,y,z-.48,r*.116,r*.116,.27)
    else:
        p('gem','glow',x,y,z-.4,r*.43,r*.53,.32)

def wings(x,y,z,r):
    for s in (-1,1):
        for j in range(3):
            p('quill',['gold','accent','ivory'][j],x+s*r*(.69-.075*j),y+r*(.27-.225*j),z,
              r*(1.03-.14*j),.187*r,.41,s*(31-9*j))

# Frontones y vitrinas compartidos. El Criadero conserva el mostrador de ART-027.
start('crest')
for s in (-1,1):
    p('soft','dark',s*7.83,6.12,-6.68,.56,10.9,.65)
    for y in (1.4,8.7,11.3):
        p('soft','gold',s*7.83,y,-6.68,.85,.28,.87)
    p('gem','glow',s*7.83,11.94,-6.68,.87,1.49,.87)
    p('soft','accent',s*5.72,11.66,-6.55,6.45,.56,.88)
    p('quill','gold',s*5.52,12.15,-6.57,5.86,.37,.67)
p('soft','dark',0,12,-6.41,8,1.36,1)
wings(0,13.27,-6.66,3.7)
seal(0,13.27,-6.97,4.18)

start('counter')
p('soft','dark',0,2.49,-4.71,14.12,4.92,.34)
p('box','ink',0,6.62,-1.69,14.5,4.8,.27)
p('box','ocean',0,5.17,-3.39,14,.35,3.37)
for y in (.41,4.58,5.17):
    p('box','gold',0,y,-5.08,14.14,.115,.16)
for s in (-1,1):
    p('soft','accent',s*4.57,2.51,-4.94,4.41,3.32,.18)
    p('box','gold',s*6.71,2.5,-5.11,.09,4.19,.13)
    for j in range(3):
        p('gem','gold' if j!=1 else 'glow',s*(3.37+j*1.16),2.52,-5.11,.52,1.22 if j==1 else .66,.26)
    p('quill','gold',s*4.55,1.42,-5.08,3.61,.16,.12)
    p('quill','gold',s*4.55,3.62,-5.08,3.61,.16,.12)
seal(0,2.54,-5,4.06,True)

for key in ('shop','carry','robux','boss'):
    start(key)
    for j in (-1,0,1):
        x=4.38*j
        p('soft','gold',x,5.49,-3.36,3.46,.27,2.23)
        p('soft','accent',x,5.65,-3.36,3.25,.12,2)
        if key=='shop':
            for i in range(3):
                disk('gold',x+i*.23-.23,6.51+i*.24,-3.18-i*.25,1.54,.3)
            disk('brass',x+.23,6.99,-3.61,1.24)
            p('gem','ivory',x+.23,6.99,-3.8,.72,.99,.2)
        elif key=='carry':
            p('ring','gold',x,7.65,-3.28,1,1,.3)
            p('r',['berry','accent','oak'][j+1],x,6.76,-3.37,2.14,2.04,1.4)
            p('soft','dark',x,6.38,-4.09,1.7,.84,.25)
            p('soft','gold',x,6.9,-4.21,1.75,.1,.08)
            p('gem','ivory',x,6.9,-4.3,.36,.49,.12)
        elif key=='boss':
            p('ring','gold',x,7.93,-3,.67,.69,.22)
            seal(x,6.8,-3.6,2.57,True)
        else:
            p('gear','gold',x,6.92,-3,2.6,2.6,.22,15*j)
            disk('ink',x,6.92,-3.16,1.96)
            p('gem','glass',x,6.92,-3.63,1.5,1.98,1.04)
            p('quill','ivory',x-.21,7.32,-4.06,.56,.13,.08,55)

start('gate')
for s in (-1,1):
    x=s*12.8
    p('soft','dark',x,9,0,2.38,18,2.72)
    p('soft','accent',x,9,-1.37,1.57,12.4,.22)
    p('quill','glow',x,9,-1.59,.33,10.12,.17)
    for y in (1.2,2.2,15.7,17.4):
        p('soft','gold',x,y,0,3.09,.48,3.25)
    p('gem','glow',x,19.65,0,1.92,4.51,1.92)
    seal(x,13.84,-1.82,3.64)
    p('soft','gold',s*9.84,15.98,0,6.88,.55,1.1,s*34)
    p('quill','gold',s*8.16,18.56,0,8.5,1.16,1)
p('soft','dark',0,17,0,25.9,2.24,2.16)
p('box','gold',0,15.86,0,25.4,.25,2.24)
p('soft','accent',0,17,-1.14,14.4,1.95,.3)
wings(0,21,-.47,6.01)
seal(0,21,-.97,6.34,True)

start('house')
for s in (-1,1):
    x=5.2*s
    p('soft','dark',x,6.55,-.45,.83,2.44,.8)
    p('gem','glow',x,6.56,-1.04,.78,1.52,.71)
    for y in (5.39,7.71):
        p('soft','gold',x,y,-.66,1.16,.26,1.14)
p('quill','gold',0,9.6,-.39,10.61,.48,.41)
seal(0,9.73,-.72,2.11)

start('plot')
for s in (-1,1):
    x=s*5.52
    p('soft','dark',x,2,0,1.24,4,1.24)
    p('soft','accent',x,2,-.59,.75,3.3,.2)
    p('soft','gold',x,4,0,1.51,.29,1.51)
    p('gem','glow',x,5.24,0,1.27,2.46,1.27)
    seal(x,2.54,-.79,1.81)

start('tower')
p('soft','ink',0,15,-4.57,8.63,17.24,.67)
for s in (-1,1):
    p('soft','gold',s*4.07,14,-4.94,.31,18.87,.4)
    p('quill','accent',s*2.98,10.65,-4.96,.66,7.73,.31)
for y in (5.3,6.2,22.97):
    p('soft','gold',0,y,-4.83,9.6,.39,1)
p('box','brass',0,11.83,-5.11,.29,9.66,.33)
seal(0,8.54,-5.33,3.08)
seal(0,18.68,-5.14,9.74,True)

start('capsule')
p('orb','accent',0,0,0,2.12,2.75,2.12)
p('soft','dark',0,-.15,0,2.18,.46,2.19)
p('ring','gold',0,1.38,0,.68,.68,.22)
seal(0,-.17,-1.08,1.19)

start('banner')
p('soft','dark',0,10,0,7,14.3,.51)
p('box','accent',0,10,-.28,5.76,12.72,.15)
for y in (3,16.94):
    p('box','gold',0,y,-.4,7.14,.25,.45)
p('gem','gold',0,3,-.5,5.4,4.35,.32)
seal(0,11.18,-.52,5.42)
p('quill','ivory',0,6.88,-.51,.42,2.92,.24)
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

for x,k,tint in [(-32,'shop','10AF94'),(-14,'robux','D64177'),(14,'boss','835DDD'),(32,'carry','2990CE')]:
    for part in ('counter',k,'crest'):
        show(part,x,0,tint)
show('tower',0,1)
show('gate',0,12)
show('plot',0,-12)
for i,tone in enumerate(('C88955','B9D8EE','FFC541','9249D0')):
    show('capsule',-4.2+i*2.8,-15,tone)
show('house',61,5)
show('banner',-60,5)
b.ops.object.camera_add(location=(6,-103,31))
scene.camera=b.context.object
scene.camera.rotation_euler=(Vector((0,-1,10))-scene.camera.location).to_track_quat('-Z','Y').to_euler()
scene.camera.data.type='ORTHO'
scene.camera.data.ortho_scale=87
scene.world=b.data.worlds.new('Noche')
if scene.world.node_tree:
    scene.world.node_tree.nodes['Background'].inputs[0].default_value=(.008,.022,.056,1)
for x,y,z,power,color in [(-22,-27,32,34000,(1,.84,.69)),(31,-24,18,25000,(.71,.87,1)),(0,5,31,22000,(.6,.8,1))]:
    b.ops.object.light_add(type='AREA',location=(x,y,z))
    lamp=b.context.object
    lamp.data.energy=power
    lamp.data.size=24
    lamp.data.color=color
    lamp.rotation_euler=(Vector((x*.65,0,6))-lamp.location).to_track_quat('-Z','Y').to_euler()
scene.render.engine='CYCLES'
scene.cycles.samples=8
scene.cycles.use_denoising=True
scene.render.resolution_x=1800
scene.render.resolution_y=720
scene.render.resolution_percentage=100
scene.render.filepath=str(root/'art/referencias/CiudadRelojera.png')
scene.view_settings.look='AgX - Medium High Contrast'
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/CiudadRelojera.blend'),compress=True)
before,rest=client.read_text(encoding='utf-8').split('[==[',1)
after=rest.split(']==]',1)[1]
data=dict(palette=palette,models=models,geometry=geometry)
client.write_text(before+'[==['+json.dumps(data,separators=(',',':'))+']==]'+after,encoding='utf-8')
b.ops.render.render(write_still=True)
