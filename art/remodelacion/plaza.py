"""Abrir Plaza.blend en Blender con -P plaza.py. Se mantiene la malla por separado del mapa."""
import bpy,struct,base64,xml.etree.ElementTree as ET,json
from pathlib import Path
root=Path(__file__).resolve().parents[2]
kit=root/'Kit_Build_a_Watch/BuildAWatch'
out=Path(__file__).resolve().parent
client=root/'game/src/StarterPlayer/StarterPlayerScripts/Client'
xml=ET.parse(kit/'04_Studio/Plaza.rbxmx')
print('Instancias de maqueta',len(xml.findall('.//Item')))
obj=bpy.data.objects['Lobby/Tiko']
bpy.ops.object.select_all(action='DESELECT')
obj.select_set(True)
bpy.context.view_layer.objects.active=obj
# El pedestal se eleva sobre la tarima sin mover el pivote de la torre original.
obj.location.z+=.24
# Reducir solo la copia de ejecución. El GLB y la escena conservan el detalle de autor.
mod=obj.modifiers.new('Cliente','DECIMATE')
mod.ratio=.46
mod.use_collapse_triangulate=True
bpy.context.view_layer.update()
mesh=obj.evaluated_get(bpy.context.evaluated_depsgraph_get()).to_mesh()
mesh.calc_loop_triangles()
print('Cliente triangulos',len(mesh.loop_triangles))
verts=[obj.matrix_world@v.co for v in mesh.vertices]
lo=[min(v[i] for v in verts) for i in range(3)]
hi=[max(v[i] for v in verts) for i in range(3)]
mid=[(x+y)/2 for x,y in zip(lo,hi)]
buf=bytearray()
for v in verts:buf.extend(struct.pack('<hhh',*[round(x*1000) for x in (v.x-mid[0],v.z-mid[2],mid[1]-v.y)]))
for t in mesh.loop_triangles:buf.extend(struct.pack('<HHHB',*t.vertices,t.material_index+1))
colors=','.join('"'+m.name[:6]+'"' for m in mesh.materials)
(client/'PlazaModel.luau').write_text('-- plaza.py / Lobby/Tiko\nreturn {count=%d,height=%.3f,colors={%s},raw="%s"}\n'%(len(verts),mid[2],colors,base64.b64encode(buf).decode()),encoding='utf8')
obj.modifiers.remove(mod)
import sys
if '--cliente' in sys.argv: sys.exit(0)
bpy.ops.export_scene.gltf(filepath=str(out/'Despertador.glb'),use_selection=True,export_format='GLB',export_apply=True,export_cameras=False,export_lights=False)
bpy.ops.wm.save_as_mainfile(filepath=str(out/'Plaza.blend'),compress=True)
print('Limites',lo,hi)
