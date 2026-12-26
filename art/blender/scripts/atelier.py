"""Desde la raíz: blender -b -P art/blender/scripts/atelier.py"""
from pathlib import Path
from math import pi, sin, cos, radians
import bpy as b
from mathutils import Matrix, Vector

root = Path(__file__).resolve().parents[3]
b.ops.wm.read_factory_settings(use_empty=True)
scene = b.context.scene
palette = dict(ink='152A42', trim='0C4957', roof='108784', tile='25B6A5',
               sun='FFAE35', gold='FFDA74', glass='88E9F1', glow='FFF1AC',
               plaster='FFE2AC', red='EE5540', snow='FFF7DE', oak='8E4833',
               bush='36B878', leaf='84DD64', shadow='116756', rose='FF756E')
mats = {}
rows = []
for key, rgb in palette.items():
    mat = b.data.materials.new(key)
    col = tuple((x/255)**2.2 for x in bytes.fromhex(rgb))
    mat.diffuse_color = (*col, 1)
    mat.node_tree.nodes.get('Principled BSDF').inputs['Base Color'].default_value = (*col, 1)
    mats[key] = mat


def part(name, color, x, y, z, w, h, depth, angle=0, kind='B', pitch=0):
    rows.append([name, color, x, y, z, w, h, depth, angle, kind, pitch])
    if kind == 'D':
        b.ops.mesh.primitive_cylinder_add(vertices=48, radius=.5, depth=1)
    elif kind == 'S':
        b.ops.mesh.primitive_ico_sphere_add(subdivisions=2, radius=.5)
    else:
        b.ops.mesh.primitive_cube_add(size=1)
    obj = b.context.object
    obj.name = name
    rot = Matrix.Rotation(pi/2, 4, 'X') @ Matrix.Rotation(radians(angle), 4, 'Z') @ Matrix.Rotation(radians(pitch), 4, 'X')
    obj.matrix_world = Matrix.Translation((x,-z,y)) @ rot @ Matrix.Diagonal((w,h,depth,1))
    obj.data.materials.append(mats[color])


# Fachada tras el banco de trabajo. El centro del suelo del plot es el origen.
part('Casa','plaster',0,5.35,21.8,30,10.7,3)
for y,w,h,c in [(.65,31,1.25,'trim'),(1.32,31,.2,'sun'),(9.4,31,.46,'ink'),
                (9.87,32,.46,'sun'),(10.38,32.6,.63,'trim'),(10.84,32.6,.28,'tile')]:
    part('Cornisa',c,0,y,21,w,h,4.4)
for i in range(4):
    part('Cubierta','roof' if i%2==0 else 'trim',0,11.4+i*.85,21.6,31-1.6*i,1,5-i*.82)
for sign in [-1,1]:
    for x in [4.65,14.2]:
        part('Pilastra','trim',sign*x,5,20,1,9,1)
        for y in [1.6,8.8]:
            part('Capitel','gold',sign*x,y,19.92,1.34,.4,1.32)
    part('Cristalera','ink',sign*9.5,5.4,19.95,7.4,6.85,.6)
    for i in [-1,0,1]:
        part('Vidrio','glass',sign*9.5+i*2.3,5.4,19.57,2.02,6.14,.16)
    for y in [3.5,6.8]:
        part('Marco','trim',sign*9.5,y,19.4,7.1,.2,.23)
    for i in range(7):
        x = 9.5*sign + (i-3)*1.18
        tone = 'red' if i%2==0 else 'snow'
        part('Toldo',tone,x,8.45,18.5,1.18,.26,3.1,pitch=-18)
        part('Faldón',tone,x,7.7,17,1.18,.72,.28)
    part('Jardinera','oak',sign*9.5,1.45,18.72,7.75,1.44,1.8)
    for i in range(6):
        part('Follaje','bush' if i%2 else 'leaf',sign*9.5+i*1.18-3,2.38,18.58,1.86,1.25,1.55,kind='S')
        part('Flor','rose' if i%2 else 'glow',sign*9.5+i*1.18-3,2.78,18.05,.55,.58,.58,kind='S')
    part('Lateral','trim',sign*16.4,.61,0,.76,1,40)
    part('Ribete','gold',sign*16.4,1.15,0,.6,.1,40)
    for z in [-19,6]:
        for y,w,h,c in [(.7,1.65,1.4,'trim'),(1.52,1.65,.25,'sun'),(3.9,.5,4.8,'trim'),
                        (6.23,1.65,.32,'sun'),(7.18,1.25,1.62,'glow'),(8.12,1.88,.35,'trim'),
                        (8.59,.75,.72,'gold')]:
            part('Farol',c,sign*16.4,y,z,w,h,w)
    for z in [-9,14]:
        part('Tronco','oak',sign*20,3.3,z,1.28,6.6,1.28)
        for x,y,w,c in [(0,7,7.7,'shadow'),(-1.25,9,6.2,'bush'),(1.65,8.3,5,'leaf'),(0,11.1,5,'bush')]:
            part('Copa',c,sign*20+x,y,z,w,w*.91,w,kind='S')
    for x in [3.9,4.35]:
        part('Carril','gold' if x<4 else 'trim',sign*x,.228,-32,.15,.05,20)
    for x in [1,2]:
        part('Borde','sun' if x==1 else 'trim',sign*(15+.48*x),.745,0,.24,.06,39)
part('Puerta','trim',0,4.9,19.84,7.9,9.1,.7)
for x in [-1.75,1.75]:
    part('Puerta','ink',x,4.7,19.36,3.25,8.5,.38)
    part('Vidrio','glow',x,6.45,19.1,2.64,3.81,.21)
for y,c,w in [(14.4,'trim',10),(15.2,'roof',9),(16.1,'tile',7),(17.1,'trim',5),(18,'gold',1.3)]:
    part('Remate',c,0,y,20.5,w,1.35,4.2 if w>2 else 1.3)
for z,rad,c in [(18.32,4.85,'ink'),(18,4.54,'sun'),(17.72,4.18,'trim'),(17.42,3.86,'snow')]:
    part('Reloj',c,0,12.75,z,rad*2,rad*2,.42,kind='D')
for i in range(12):
    t = pi*i/6
    part('Minutos','ink',3.26*sin(t),12.75+3.26*cos(t),17.12,.25,.74 if i%3==0 else .47,.18,-i*30)
for deg, length in [(-56,2.8),(58,2.17)]:
    part('Aguja','ink',-sin(radians(deg))*length/2,12.75+cos(radians(deg))*length/2,16.89,.32,length,.2,deg)
part('Eje','red',0,12.75,16.65,.84,.84,.34,kind='D')
for i in range(4):
    for side in [-1,1]:
        part('Ruta','glow',side*.86,.245,-41+i*2,2.08,.065,.36,side*26)
# Luz y cámara para abrir el archivo en Blender.
b.ops.object.light_add(type='SUN', rotation=(.42,-.35,.22))
b.context.object.data.energy=3
b.ops.object.camera_add(location=(8,60,15))
scene.camera=b.context.object
scene.camera.rotation_euler=(Vector((0,-6,7))-scene.camera.location).to_track_quat('-Z','Y').to_euler()
scene.camera.data.lens=44
b.context.preferences.filepaths.save_version=0
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/TallerPlaza.blend'),compress=True)
import json
data = dict(colors=palette, parts=[[round(v,4) if isinstance(v,float) else v for v in row] for row in rows])
(root/'game/src/StarterPlayer/StarterPlayerScripts/Client/AtelierGeometry.luau').write_text(
    '-- Generado desde art/blender/scripts/atelier.py\nreturn [=[' + json.dumps(data,separators=(',',':')) + ']=]\n',encoding='utf8')
print('Piezas por taller',len(rows))
