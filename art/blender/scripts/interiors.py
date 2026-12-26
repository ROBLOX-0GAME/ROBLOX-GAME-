"""ART-030. Desde la raíz ejecutar blender -b -P art/blender/scripts/interiors.py."""
from pathlib import Path
import json
from math import pi, sin, cos, radians
import bpy as b
from mathutils import Vector

root = Path(__file__).resolve().parents[3]
client = root/'game/src/StarterPlayer/StarterPlayerScripts/Client/Scenery.client.luau'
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


for key in ("Comoda","Armario","Relojera","Estufa"):
    start(key)
    p("soft","oak",0,0,0,3.81,1.94,1.8)
    p("soft","ink",0,-.78,0,4,.29,1.98)
    p("soft","gold",0,.83,0,4.08,.22,2.03)
    p("soft","dark",0,.98,0,4.16,.15,2.08)
    for side in (-1,1):
        p("soft","brass",side*1.8,0,-.92,.22,1.63,.19)
    if key=="Comoda":
        for y in (-.33,.35):
            p("soft","accent",0,y,-.96,3.26,.59,.15)
            for side in (-1,1):
                p("gem","gold",side*.9,y,-1.11,.27,.27,.23)
    elif key=="Estufa":
        p("soft","ink",0,0,-.99,2.9,1.24,.18)
        for i in range(-3,4):
            p("quill","berry" if i%2 else "glow",i*.34,-.13,-1.12,.17,.61+.17*(i%2),.1)
        p("soft","gold",0,.55,-1.15,2.56,.11,.18)
        p("soft","ink",1.49,1.67,.61,.48,1.76,.46)
        p("soft","brass",1.49,2.52,.61,.63,.23,.6)
    elif key=="Relojera":
        for side in (-1,1):
            p("gear","brass",side*1.04,0,-.98,1.05,1.05,.21)
            p("gem","glow",side*1.04,0,-1.14,.34,.34,.19)
        p("gear","gold",0,0,-1.14,1.38,1.38,.21)
        p("gem","accent",0,0,-1.32,.7,.7,.27)
    else:
        for side in (-1,1):
            p("soft","accent",side*.81,0,-1,1.52,1.34,.18)
            p("gem","gold",side*.3,0,-1.17,.28,.36,.24)
            p("soft","oak",side*1.73,2.12,0,.28,2.24,1.8)
        p("soft","oak",0,2.12,.84,3.33,2.24,.19)
        p("soft","brass",0,3.28,0,4.06,.25,2.05)
        p("gear","gold",0,3.33,-1,.77,.77,.14)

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



for i,key in enumerate(models):
    show(key,(i-1.5)*4.7,0)
b.ops.object.camera_add(location=(2,-28,7))
scene.camera=b.context.object
scene.camera.rotation_euler=(Vector((0,0,1))-scene.camera.location).to_track_quat('-Z','Y').to_euler()
scene.camera.data.type='ORTHO'
scene.camera.data.ortho_scale=20.4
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
scene.render.filepath=str(root/'art/referencias/Mobiliario.png')
scene.view_settings.look='AgX - Medium High Contrast'
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/Mobiliario.blend'),compress=True)
before,rest=client.read_text(encoding='utf-8').split('[==[',1)
after=rest.split(']==]',1)[1]
data=dict(palette=palette,models=models)
client.write_text(before+'[==['+json.dumps(data,separators=(',',':'))+']==]'+after,encoding='utf-8')
b.ops.render.render(write_still=True)
