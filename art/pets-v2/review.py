import bpy as b,sys
from math import pi
from pathlib import Path
s=b.context.scene
s.cycles.samples=8;s.cycles.use_denoising=True
s.render.resolution_percentage=100
s.render.image_settings.file_format='JPEG'
s.render.image_settings.quality=93
for key,angle,frame in [('Frente',.22,0),('Perfil',1.57,15),('Dorso',3.14,36),('Gesto',-.49,67)]:
 if s.frame_end==45 and key!='Frente':break
 s.render.resolution_percentage=150 if key=='Frente' else 100
 s.frame_set(frame)
 for o in s.objects:
  if not o.parent and o.type=='EMPTY':o.rotation_euler.z=angle
 s.render.filepath=str(Path(b.data.filepath).with_suffix(''))+key+'.jpg'
 b.ops.render.render(write_still=True)
