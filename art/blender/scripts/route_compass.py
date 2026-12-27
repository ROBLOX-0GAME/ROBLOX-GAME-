"""DEV-035. Blender 5.3 -b --factory-startup -P art/blender/scripts/route_compass.py"""
import bpy, math, struct, base64
from pathlib import Path

root = Path(__file__).resolve().parents[3]
bpy.ops.wm.read_factory_settings(use_empty=True)
scene = bpy.context.scene
scene.render.engine = 'CYCLES'
scene.cycles.samples = 32
scene.cycles.use_denoising = True
scene.render.film_transparent = True
scene.render.resolution_x = scene.render.resolution_y = 480
scene.render.resolution_percentage = 100
scene.view_settings.view_transform = 'Standard'
scene.render.image_settings.color_mode = 'RGBA'
bpy.context.preferences.filepaths.save_version = 0

def finish(name, col, metal):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    b = m.node_tree.nodes.get("Principled BSDF")
    b.inputs['Base Color'].default_value = (*col, 1)
    b.inputs['Metallic'].default_value = metal
    b.inputs['Roughness'].default_value = .31
    m.diffuse_color = (*col, 1)
    return m

gold = finish("Latón", (.92,.43,.085), .56)
light = finish("Oro pulido", (1,.74,.26), .36)
navy = finish("Esmalte", (.008,.029,.067), .12)
mint = finish("Cristal", (.13,1,.95), .08)
teal = finish("Zafiro", (.005,.5,.72), .2)
bronze = finish("Cobre", (.33,.105,.018), .44)

def bevel(name, mat, width=.012):
    obj = bpy.context.object
    obj.name = name
    obj.data.materials.append(mat)
    mod = obj.modifiers.new('Pulido', 'BEVEL')
    mod.width, mod.segments = width, 3

def disc(r,z,mat,name):
    bpy.ops.mesh.primitive_cylinder_add(vertices=96,radius=r,depth=.06,location=(0,0,z))
    bevel(name,mat,.018)

disc(.99,0,bronze,"Fondo")
disc(.956,.04,gold,"Bisel")
disc(.856,.08,light,"Filete")
disc(.819,.12,navy,"Esfera")
for i in range(32):
    a = math.tau*i/32
    big = i%4==0
    r = .899 if big else .752
    bpy.ops.mesh.primitive_cube_add(size=1,location=(r*math.sin(a),r*math.cos(a),.081 if big else .16))
    ob = bpy.context.object
    ob.rotation_euler.z = -a
    ob.dimensions = (.091,.08,.04) if big else (.023,.056,.02)
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    bevel("Índice",mint if big else gold,.009)

def facet(name, pts, mat):
    mesh = bpy.data.meshes.new(name)
    mesh.from_pydata(pts,[],[tuple(range(len(pts)))])
    obj = bpy.data.objects.new(name,mesh)
    scene.collection.objects.link(obj)
    mesh.materials.append(mat)
    obj.modifiers.new("Relieve","SOLIDIFY").thickness=.014

for side, mat in [(-1,mint),(1,teal)]:
    tip,wing,base = (0,.78,.23),(side*.5,-.42,.22),(0,-.17,.33)
    facet("Aguja", [tip,wing,base] if side<0 else [tip,base,wing], mat)
    facet("Contrapeso",[(0,-.68,.20),(side*.2,-.32,.19),(0,-.23,.22)], gold if side<0 else bronze)
disc(.142,.335,bronze,"Eje")
disc(.105,.37,light,"Corona")
for x,y,energy in [(-2,2,260),(2,-1,105)]:
    bpy.ops.object.light_add(type='AREA',location=(x,y,3))
    lamp=bpy.context.object
    lamp.data.energy=energy
    lamp.data.shape='DISK'
    lamp.data.size=3
bpy.ops.object.camera_add(location=(0,0,5))
scene.camera=bpy.context.object
scene.camera.data.type='ORTHO'
scene.camera.data.ortho_scale=2.04
png=root/'art/referencias/BrujulaRuta.png'
scene.render.filepath='//../../referencias/BrujulaRuta.png'
bpy.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/BrujulaRuta.blend'))
scene.render.filepath=str(png)
bpy.ops.render.render(write_still=True)
img=bpy.data.images.load(str(png))
img.colorspace_settings.name='Non-Color'
img.scale(96,96)
pixels=img.pixels[:]
raw=bytearray()
for y in reversed(range(96)):
    for x in range(96):
        i=4*(96*y+x)
        r,g,b,a=[max(0,min(255,round(v*255))) for v in pixels[i:i+4]]
        v=((r>>3)<<10)+((g>>3)<<5)+(b>>3)
        raw.extend(struct.pack('<H',max(1,v) if a>125 else 0))
payload=base64.b64encode(raw).decode()
(root/'game/src/ReplicatedStorage/Shared/UICompassArt.luau').write_text(
    '-- Generado por route_compass.py\nreturn {Compass={96,96,"'+payload+'"}}\n',encoding='utf8')
