"""Run with Blender in background from repo root. -- sample / pets / eggs"""
import bpy as b, bmesh, json, sys, csv
from pathlib import Path
from mathutils import Vector as V, Matrix
from math import pi,sin,cos,radians
assert b.app.background
mode=sys.argv[-1]
root=Path(__file__).resolve().parents[2]
src=root/'BuildAWatch_Pets'
out=Path(__file__).resolve().parent
dest=out/'export'
dest.mkdir(exist_ok=True)
doc=json.loads((src/'Coleccion.json').read_text(encoding='utf-8'))
egg=mode=='eggs'
name='Huevos' if egg else 'Mascotas'
b.ops.wm.open_mainfile(filepath=str(src/'Blender'/(name+'.blend')),use_scripts=False)
s=b.context.scene
s.frame_set(0)
b.context.preferences.filepaths.save_version=0
G='FFB82C';Y='FFDF59';D='24162F';W='FFFFFB';T='06BDAE';F='FF6686';K='FFF0CA';I='3BEAFF'
pair=(-1,1)
def material(c):
 m=b.data.materials.get(c)
 if not m:
  m=b.data.materials.new(c);m.use_nodes=True
  m.diffuse_color=[((int(c[j:j+2],16)/255+.055)/1.055)**2.4 for j in [0,2,4]]+[1]
  shader=m.node_tree.nodes.get('Principled BSDF')
  shader.inputs['Base Color'].default_value=m.diffuse_color
  shader.inputs['Roughness'].default_value=.27
  shader.inputs['Metallic'].default_value=.48 if c==G else .04
  if c in [I,'FF49DE','FF6116',Y]:
   shader.inputs['Emission Color'].default_value=m.diffuse_color
   shader.inputs['Emission Strength'].default_value=.48
 return m
def joint(key,p=(0,0,0)):
 global group
 group=key
 groups.setdefault(key,[V(p),[],[],[]])
def shape(c,pts,faces,smooth=True):
 p,v,f,m=groups[group]
 base=len(v);v.extend([tuple(V(x)-p) for x in pts])
 for face in faces:
  f.append([base+i for i in face]);m.append((c,smooth))
def tube(c,points,radii,n=6,smooth=True):
 pts=[];faces=[]
 u=None
 for j,(p,r) in enumerate(zip(points,radii)):
  axis=(V(points[min(j+1,len(points)-1)])-V(points[max(j-1,0)])).normalized()
  if u is None:u=axis.orthogonal().normalized()
  y=axis.cross(u).normalized();u=y.cross(axis).normalized()
  for k in range(n):
   a=k*2*pi/n;pts.append(V(p)+r*(cos(a)*u+sin(a)*y))
   if j:
    i=j*n+k;l=j*n+(k+1)%n;faces.append((i-n,l-n,l,i))
 stripes=isinstance(c,list)
 shape(c[0] if stripes else c,pts,faces+[list(range(n)),list(range(len(pts)-n,len(pts)))],smooth)
 if stripes:
  colors=groups[group][3]
  for j in range(len(faces)):colors[len(colors)-len(faces)-2+j]=(c[j//n],smooth)
  colors[-1]=(c[-1],smooth)
def bar(c,a,z,r,n=5):tube(c,[a,z],[r,r],n)
def tor(c,p,r,w,angle=0,hor=False,n=16):
 pts=[];faces=[];m=3 if low else 5
 rot=Matrix.Rotation(radians(angle),3,'Y')@Matrix.Rotation(0 if hor else pi/2,3,'X')
 for j in range(n):
  a=2*pi*j/n
  for k in range(m):
   d=k*2*pi/m;q=r+w*cos(d)
   pts.append(V(p)+rot@V((q*cos(a),q*sin(a),w*sin(d))))
   i=j*m+k;l=j*m+(k+1)%m
   faces.append((i,l,(l+m)%(n*m),(i+m)%(n*m)))
 shape(c,pts,faces)
def blob(c,x,y,z,w,d,h,ang=0,kind='ball',n=None):
 # Rounded superellipsoid, diamond-cut crystal or tapered feather
 n=n or (6 if low else 10)
 power=.36 if kind=='box' else 1
 if kind=='box':n=8 if low else 12
 def powr(t):return abs(t)**power*(1 if t>=0 else -1)
 bands=[0] if low else [-.56,.56]
 if kind=='box':bands=[-1,1] if low else [-1.39,-.65,.65,1.39]
 elif kind=='gem':bands=[0] if low else [-.52,.22]
 elif kind=='leaf':bands=[-.19] if low else [-.63,.23]
 elif kind=='eye':bands=[-.72,0,.72] if not low else [-.45,.45]
 if kind=='box' and w>.62:
  power=.45
  if not low:n=16;bands=[-1.49,-1.16,-.45,.45,1.16,1.49]
 rot=Matrix.Rotation(radians(ang),3,'Y')
 pts=[(0,0,-h)];faces=[]
 for j,a in enumerate(bands):
  r=powr(cos(a))*(1-.24*sin(a) if kind=='leaf' else 1)
  for k in range(n):
   t=(k+.5)*2*pi/n
   pts.append((w*r*powr(cos(t)),d*r*powr(sin(t)),h*powr(sin(a))))
   u=1+j*n+k;v=1+j*n+(k+1)%n
   faces.append((0,v,u) if j==0 else (u-n,v-n,v,u))
   if j==len(bands)-1:faces.append((u,v,1+n*len(bands)))
 pts.append((0,0,h))
 if kind=='smile':pts=[(a,b,min(t,t*.37)+.043*(a/w)**2) for a,b,t in pts]
 shape(c,[V((x,y,z))+rot@V(pt) for pt in pts],faces,kind!='gem')
def disc(c,x,y,z,r,n=12,d=.05):
 bar(c,(x,y+d,z),(x,y,z),r,n)
def dial(x,y,z,r,face):
 disc(G,x,y,z,r,10 if low else 20,.115)
 disc(face,x,y-.012,z,r*.81,9 if low else 18)
 ink=G if face!=K else 'AD5B0D'
 if not low:
  for k in range(4 if level<4 else 8):
   a=k*pi/(2 if level<4 else 4)
   bar(ink,(x+sin(a)*r*.58,y-.02,z+cos(a)*r*.58),(x+sin(a)*r*.73,y-.02,z+cos(a)*r*.73),r*.048,4)
 for t in pair:bar(ink,(x,y-.026,z),(x+t*r*.48,y-.026,z+r*(.32+.11*t)),r*.074,4)
 if not low:disc(Y,x,y-.055,z,.125*r,7)
def face(x,y,z,sc=1):
 for t in pair:
  u=x+t*.30*sc
  if i in [34,45]:blob('473043',u,y+.045,z,.22*sc,.058,.21*sc,-t*23)
  lift=.405 if i==3 else 0
  if i==3:
   blob(A,u,-.29,z+lift,.223,.26,.253,0,'eye')
   disc(K,u,-.551,z+lift,.18,9)
  col=I if i in [13,16] else 'E82DCE' if i==15 else '241328'
  blob(col,u,y-.022-lift*.11,z+lift,.134*sc,.064*sc,.15*sc,0,'eye',8 if low else 12)
  blob(W,u-.031*sc,y-.084*sc-lift*.11,z+lift+.052*sc,.041*sc,.018,.041*sc,n=6)
  blob(F,x+t*.416*sc,y-.016,z-.16*sc,.09*sc,.024,.044*sc,n=6)
 blob('671830',x,y-.035,z-.154*sc,.151*sc,.05,.114*sc,kind='smile',n=10)
 blob('FF637B',x,y-.078,z-.205*sc,.094*sc,.025,.059*sc,n=7)
 if bird:blob('FF9417',x,y-.088,z-.04*sc,.137*sc,.102,.081*sc,0,'gem',5)
 elif i in [1,2,7,9,15,17,19,20,23,30,31,34,36,39,40,42,43,45]:
  blob('47202A',x,y-.065,z-.015*sc,.064*sc,.046,.04*sc,n=6)
 if i in [5,8,12,16,31,40] and not low:
  for t in pair:blob(W,x+t*.086*sc,y-.077,z-.09*sc,.032,.026,.057,0,'gem',4)
def pet():
 global bird
 bird=i in [10,11,18,21,35,41,44,46]
 joint('Cara')
 mask=i==13
 fish=i in [5,14,25,26,28,42]
 legs=i not in [3,4,5,6,14,16,25,26,27,28,37,42,47,48]
 quad=i in [1,2,6,7,9,12,17,19,20,23,24,30,31,32,33,36,38,39,40,43,45]
 if i==48:
  blob(A,0,0,.105,.812,.594,.546,0,'eye',14)
  tor(B,(0,0,-.179),.699,.057,0,True,14)
 elif i in [14,26,27,28,33,37,42,47]:
  blob(A,0,0,.128,.754,.577,.502,0,'eye',14)
 else:blob(A,0,0,.16,.66,.48,.47,0,'box')
 if i==30:
  for k in range(7):
   a=k*pi/6
   blob(W,.572*cos(a),-.256,.227+.411*sin(a),.181,.212,.18,n=7)
 if i in [10,35]:
  for t in pair:blob(G if i==10 else '17347E',t*.322,-.476,.387,.079,.071,.339,t*64,'leaf',7)
 if i==22:
  for k in range(2):bar('672D1D',(0,.21,-.32-k*.151),(0,.21,-.396-k*.151),.447,10)
 if i==2:blob(K,0,-.431,.369,.16,.07,.255,0,'leaf')
 if mask:blob('151530',0,-.46,.17,.565,.075,.304,0,'box')
 if i in [1,2,5,7,9,14,17,19,20,23,25,28,31,33,34,36,41,42,45]:
  blob(W if fish or i in [31,41,45] else K,0,-.438,-.067,.601,.082,.234,0,'box')
 face(0,-.541 if mask or i in [14,26,27,28,33,37,42,47,48] else -.516,.175)
 if i not in [16,27,48]:
  blob(A,0,.235 if quad else .08,-.39,.477,.608 if quad else .434,.346,0,'box')
  bar(T if i<9 or i in [17,18,19,20,21,22,23] else G,(0,0,-.37),(0,0,-.25),.496,8 if low else 14)
 dial(0,-.571,-.462,.243,B if i in [8,13,15,28,44,46] else K)
 for t in pair:
  if legs or quad:
   for j in range(2 if quad else 1):
    x=.30*t;y=.57*j-.12
    joint(('Talon' if j else 'Pata')+str(t),(x,y,-.53))
    blob(A,x,y,-.633,.156,.185,.2,0,'box' if not low and level>2 else 'ball',7)
    blob(G if bird or i in [20,32,36,39,40] else K,x,y-.046,-.764,.163,.191,.103,0,'box' if not low and level>2 else 'ball',7)
  joint('Cara')
  if i in [1,8,12,15,16,19,20,24,31,32,36,40,45]:
   joint('Oreja'+str(t),(.43*t,0,.51))
   for d,c in enumerate([A,F if i not in [15,45,8] else B]):
    tube(c,[(.43*t,-.17*d,.49),(.49*t,-.17*d,.68),(.602*t,-.17*d,.947-.07*d)],[.234-.097*d,.173-.07*d,.021],5 if low else 8)
  if i in [2,7]:
   joint('Oreja'+str(t),(.50*t,-.12,.505))
   if i==7:
    for k,c in enumerate([A,F]):blob(c,.468*t,-.13-.112*k,.874,.175-.07*k,.135-.066*k,.498-.093*k,t*17,'box')
   else:blob('673326',.66*t,-.29,.275,.192,.153,.424,-t*21,'leaf')
  joint('Cara')
  if i in [9,17,23,30,34,43]:
   for d,c in enumerate([A,F if i!=30 else '8D61B8']):disc(c,.504*t,-.09-.021*d,.578,.238-.091*d,7 if low else 13,.15)
  if i in [4,22,29,37]:
   joint('Antena'+str(t),(.218*t,0,.54))
   bar(A,(.218*t,0,.54),(.342*t,0,.903),.042,4)
   blob(B if i in [4,29] else G,.342*t,0,.903,.112,.103,.127,n=6)
  if i in [12,16,20,24,30,36,39]:
   joint('Cuerno'+str(t),(.37*t,0,.53))
   col=B if i in [12,16,24,30,39] else G
   tube(col,[(.37*t,0,.52),(.72*t,0,.76),(.808*t,.07,1.03),(.672*t,.07,1.24)],[.134,.135,.088,.01],6)
   if i in [20,24,36]:bar(col,(.62*t,0,.72),(.476*t,0,1.038),.052)
  if i==3:
   joint('Pata'+str(t),(.31*t,0,-.51))
   blob(A,t*.531,-.12,-.413,.179,.21,.208,0,'box')
   blob(G,t*.194,-.029,-1.12,.144,.149,.082,n=6)
  if i in [6,38]:
   joint('Branquia'+str(t),(.53*t,0,.1))
   for j in [-1,0,1]:
    blob(B,(.81-.07*abs(j))*t,0,.1+j*.247,.109,.127,.349,t*(90-42*j),'leaf',6)
    if i==6 and not low:
     for k in pair:blob(B,.91*t,0,.10+j*.31+k*.085,.05,.04,.107,34*t,'leaf',5)
  if i in [5,14,18,21,25,26,41,42]:
   joint('Aleta'+str(t),(.53*t,0,-.21))
   blob(A if i in [5,18,21,41] else B,.71*t,0,-.334,.184,.16,.396,t*(53 if bird else -52),'leaf')
  if i in [8,10,11,12,22,24,28,29,32,35,44,46]:
   joint('Ala'+str(t),(.46*t,.1,.015))
   if i in [8,12,28]:
    shape(B,[(x*t,.08,z) for x,z in [(.48,.06),(1.13,.616),(1.56,-.09),(1.242,-.27),(.929,-.471),(.58,-.366),(1.055,-.136)]]+[(1.055,.31,-.136)],[(k,(k+1)%6,j) for j in (6,7) for k in range(6)],False)
    tube(G if i!=12 else A,[(.49*t,.08,.057),(1.13*t,.08,.616),(1.56*t,.08,-.09)],[.052,.061,.014],5)
    continue
   for k in range(4 if level>=4 else 3):
    length=.46+.081*k
    x=t*(.821+.078*k);z=-.25+.219*k
    tint=([G,'FF7B18','FF3A08','E92134'][k] if i==11 else (B if k!=1 else A))
    blob(tint,x,.141-k*.023,z,.18,.104,length,t*(93-15*k),'leaf',6 if low else 10)
    if level>=4 and not low:blob(Y if i!=46 else B,x+t*.19,.038-k*.023,z+.04,.061,.05,.31,t*(93-15*k),'leaf',6)
  if i in [13,43]:
   joint('Guante'+str(t),(.857*t,-.117,-.23))
   blob(B,.893*t,-.19,-.265,.341,.35,.436,18*t,'gem',8)
   tor(G,(.88*t,-.168,-.115),.312,.057,t*18,True,8 if low else 12)
   for k in range(3):blob(I if k!=1 else W,(.73+.156*k)*t,-.445,-.328,.101,.125,.187,0,'gem',5)
  if i in [37,47]:
   joint('Pinza'+str(t),(.61*t,0,-.12))
   for k in range(3):bar(A,(.39*t,.15*k,-.16),((.74+.21*k)*t,.112*k,-.58+.107*k),.08,5)
   blob(B,.91*t,0,.23,.229,.184,.392,31*t,'gem',7)
   blob(B,.736*t,0,.34,.136,.105,.238,-32*t,'gem',6)
  if i==40:
   joint('Trio'+str(t),(.852*t,.11,.06))
   blob(A,.852*t,.11,.06,.392,.327,.36,0,'box')
   face(.852*t,-.222,.098,.58)
   for q in pair:blob(B,.852*t+q*.234,.1,.406,.16,.139,.278,q*27,'leaf')
 joint('Cara')
 if i in [1,33,38,40]:
  for k in [-1,0,1]:blob('C25A19' if i==1 else B,k*.17,-.414,.538,.055,.049,.121,0,'leaf',5)
 if i in [1,17]:
  joint('Engranaje',(.449,-.459,.514))
  disc(G,.449,-.525,.514,.165,8 if low else 14,.096)
  disc('C27014',.449,-.54,.514,.086,6)
  for k in range(6):blob(G,.449+.164*sin(k*pi/3),-.485,.514+.164*cos(k*pi/3),.056,.04,.073,k*60,'gem',4)
 if i in [2,18]:
  joint('Llave',(.33,.362,.63))
  for t in pair:tor(G,(.33+.13*t,.362,.883),.12,.039,n=7 if low else 10)
  bar(G,(.33,.362,.29),(.33,.362,.888),.05,4)
 if i in [1,2,5,6,9,12,14,15,17,19,24,25,31,32,33,34,36,38,39,42,45,47]:
  for j in range(2 if i==19 else 1):
   joint('Cola'+str(j),(.32,.49,-.41))
   pts=[(.32,.49,-.41),(.704,.73,-.31),(.96,.789,-.086+j*.29),(1.01,.79,.169+j*.39),(.861,.75,.324+j*.37),(.695,.72,.264+j*.36)]
   if i==47:pts=[(.23,.31,-.1),(.85,.4,.24),(.97,.395,.831),(.69,.37,1.248),(.264,.36,1.34),(.031,.35,1.171)]
   if i in [1,2,31,45]:
    pts=[(.32,.49,-.41),(.768,.73,-.31),(1.081,.74,-.05),(1.14,.78,.297),(.97,.762,.497),(.759,.73,.409)]
   if i in [14,5,25,42]:pts=pts[:3]+[(1.21,.81,.04)]
   if i==17:
    coil=[(.325+.72*j/21,.66+.11*sin(j*.89),-.405+.746*j/21+.09*cos(j*.89)) for j in range(22)]
    tube(T,coil,[.035]*len(coil),3 if low else 5)
    disc(G,1.035,.67,.344,.144,6)
   else:
    rr=[.104,.13,.15,.139,.125,.048]
    if i in [19,31,32,36,45]:rr=[.125,.196,.233,.243,.18,.017]
    tints=[A if k%2==0 else ('CA5B18' if i==1 else B) for k in range(len(pts)-1)]
    tube(tints,pts,rr,5 if low else 9)
    if i in [14,5,25,42]:
     for q in pair:blob(B,1.348,.83,.046+q*.196,.18,.154,.326,32*q,'leaf')
    if i==15:tor(B,pts[-1],.226,.032,22,True,12);blob(D,*pts[-1],.144,.144,.144)
 if i in [4,26]:
  joint('Concha',(.46,.43,-.052))
  blob(B,.46,.43,-.052,.63,.52,.61,0,'eye')
  tor(G,(.642,.035,-.052),.406,.051,n=10 if low else 16)
  if not low:
   pts=[(.642+.029*k*sin(k*.66),-.057,-.052+.029*k*cos(k*.66)) for k in range(12)]
   tube(G,pts,[.042]*12,5)
 if i==5:
  joint('Dorsal',(0,0,.6));blob(A,0,0,.793,.238,.14,.359,30,'leaf')
  bar(G,(0,-.131,.69),(.344,-.13,1.039),.036)
 if i in [13,41,42,43,14,32,48,21]:
  joint('Cima',(0,0,.601))
  for k in (pair if i==21 else [0] if i in [42,32] else [-1,0,1]):
   blob(B if i in [21,32] else I,.199*k,0,.814,.157,.146,.193 if k else .338,(52 if i==21 else 20)*k,'leaf' if i==21 else 'gem')
 if i==41:
  for t in pair:disc(I,t*.624,-.23,.236,.218,9,.32)
 if i in [7,8,15,31]:
  disc(G,0,-.49,.536,.146);disc(A,.059,-.508,.585,.115)
 if i in [10,20,24,28,32,36,39,44,48]:
  for k in [-1,0,1]:blob(G,k*.155,-.383,.639,.109,.071,.194 if k else .249,k*21,'gem',5)
 if i==19:
  for t in pair:disc(G,.235*t,-.477,.551,.155);disc(T,.235*t,-.492,.551,.11)
 if i in [22,24]:
  joint('Flor',(0,-.36,.62))
  for k in range(5):blob(F if i==24 else W,.118*sin(k*pi*.4),-.424,.684+.118*cos(k*pi*.4),.085,.044,.114,72*k,'leaf',6)
  disc(Y,0,-.478,.684,.079,7)
 if i==27:
  joint('Casco',(0,0,.59));blob('C37532',0,.04,.584,.724,.548,.255,0,'box')
  tor(G,(0,0,.405),.652,.048,0,True,14);dial(0,-.544,.664,.186,'643899')
 if i==39:tor(G,(0,-.634,.019),.102,.029,n=9)
 if i in [9,23,44,36,11,35,46,10,30]:
  joint('Abanico',(0,.33,.17))
  crest=i in [11,35,46,10]
  for j in range(3 if crest else 12):
   a=(j-1)*.52 if crest else (j-5.5)*.345 if i==44 else j*pi/6
   r=.645 if crest else 1.074 if i==44 else .818
   x=r*sin(a);z=.15+r*cos(a)
   col=B if j%2 or crest else ('53A334' if i==23 else W if i==30 else G)
   blob(col,x,-.146 if crest else .32,z,.18,.154,.51 if i==44 else .321,a*180/pi,'ball' if i==30 else 'leaf',6 if low else 9)
   if i==44:blob(G,x,.211,z,.049,.052,.272,a*180/pi,'gem',5)
 if i==11:
  joint('Plumas',(0,.24,-.46))
  for j in [-1,0,1]:
   tube('FF6916',[(0,.24,-.46),(.287*j+.146,.315,-.84),(.44*j,.221,-1.162),(.51*j-.155,.184,-1.405)],[.061,.082,.069,.014],6)
   tor(Y,(.44*j,.183,-1.162),.088,.025,n=8)
 if i==8:
  joint('Pendulo',(0,-.514,-.59));bar(G,(0,-.514,-.59),(0,-.514,-.983),.025);blob(G,0,-.514,-.997,.141,.143,.141)
 if i==16:
  joint('Espiral',(0,.27,-.305))
  pts=[(.57-.63*cos(k*.53),.41+.017*k,-.46-.47*sin(k*.53)-.035*k) for k in range(16)]
  tube(A,pts,[.256-.012*k for k in range(16)],8)
  for k,p in enumerate(pts[1::2]):blob(B,*p,.156,.197,.291,-k*53,'gem')
 if i==3:
  joint('Resorte',(0,0,-.636))
  pts=[(.275*sin(k*pi/5),.275*cos(k*pi/5),-.594-.021*k) for k in range(25)]
  tube(T,pts,[.05]*25,3 if low else 5)
 if i in [27,48]:
  for k in range(7):
   x=(k-3)*.173
   joint('Brazo'+str(k),(x,0,-.28))
   tube(B if i==48 else A,[(x,0,-.28),(x*1.32,0,-.58),(x*1.52+.054,.136,-.785),(x*1.68-.103,.06,-.954)],[.128,.091,.065,.02],5)
   if i==48:blob(I,x*1.68-.103,.06,-.967,.075,.077,.148,0,'gem')
 if i==28:
  joint('Aguijon',(0,0,-.54));blob(A,.124,.09,-.755,.108,.089,.468,-19,'leaf')


def polish(o):
 me=o.data
 bm=bmesh.new();bm.from_mesh(me)
 bmesh.ops.recalc_face_normals(bm,faces=list(bm.faces))
 bmesh.ops.triangulate(bm,faces=list(bm.faces))
 bm.to_mesh(me);bm.free();me.update()
def bake(o,ratio):
 md=o.modifiers.new('LOD','DECIMATE');md.ratio=ratio
 deps=b.context.evaluated_depsgraph_get()
 m=b.data.meshes.new_from_object(o.evaluated_get(deps));o.modifiers.clear()
 # Blender may collapse a small decoration to two coincident, opposite triangles.
 bm=bmesh.new();bm.from_mesh(m)
 flat=[v for v in bm.verts if len(v.link_edges)==2 and len(v.link_faces)==2]
 if flat:
  bmesh.ops.delete(bm,geom=flat,context='VERTS')
  bm.to_mesh(m);m.update()
 bm.free()
 return m
def count(objects):return sum(len(o.data.polygons) for o in objects)
def limit(objects,cap):
 total=count(objects)
 if total<=cap:return
 for o in objects:
  if len(o.data.polygons)<30:continue
  orig=o.data
  o.data=bake(o,max(.12,(cap-8)/total))
 for j in range(10):
  if count(objects)<=cap:return
  o=max(objects,key=lambda x:len(x.data.polygons))
  o.data=bake(o,max(.55,1-(count(objects)-cap+4)/len(o.data.polygons)))
 assert count(objects)<=cap,(id,count(objects),cap)
def create_pet(coll):
 parent=b.data.objects[id+'_Flotar']
 for ob in list(coll.objects):
  if ob.type=='MESH':b.data.objects.remove(ob,do_unlink=True)
 pet()
 for key,(p,v,f,mats) in groups.items():
  if not f:continue
  me=b.data.meshes.new(id+'_'+key);me.from_pydata(v,[],f);me.update()
  colors=list(dict.fromkeys(c for c,_ in mats))
  for c in colors:me.materials.append(material(c))
  for face,(c,sm) in zip(me.polygons,mats):face.material_index=colors.index(c);face.use_smooth=sm
  ob=b.data.objects.new(me.name,me);coll.objects.link(ob);ob.parent=parent;ob.location=p
  if key!='Cara':
   for f in range(0,121,10):
    a=sin(f*pi/30+i*.421+(pi if '-1' in key else 0))
    ob.rotation_euler.y=.19*a if key!='Engranaje' else f*pi/60
    ob.keyframe_insert(data_path='rotation_euler',frame=f)
def improve_egg(coll):
 for o in coll.objects:
  if o.type!='MESH':continue
  me=o.data
  if 'Casco' in o.name:
   for face in me.polygons:
    if i in [1,2,3,4,5]:face.use_smooth=abs(face.normal.z)<.99
   for c in [K,T,I,Y,'FF38D6']:me.materials.append(material(c))
   for f in me.polygons:
    x,y,z=f.center
    if i in [1,2] and abs(z)>1.03+.105*sin(6*__import__('math').atan2(y,x)):f.material_index=len(me.materials)-5
    if i==1 and abs(z)<.11:f.material_index=len(me.materials)-4
    if i==7 and f.index%4==1 and abs(z)>.21:f.material_index=len(me.materials)-3
    if i==8 and abs(z)>1.20:f.material_index=len(me.materials)-1
  if 'Reloj' in o.name:
   for f in me.polygons:f.use_smooth=abs(f.normal.y)<.1
  if not low and i in [1,2,3,4,5,7] and 'Casco' in o.name:
   md=o.modifiers.new('Bisel','BEVEL');md.width=.006;md.segments=1;md.angle_limit=1.52
   me2=b.data.meshes.new_from_object(o.evaluated_get(b.context.evaluated_depsgraph_get()))
   o.modifiers.clear();o.data=me2
def packed(ob,scale):
 me=ob.data
 # Convert Blender Z up to Roblox Y up, facing local +Z
 def vec(v):return [round(t,5) for t in (v.x,v.z,-v.y)]
 uv=me.uv_layers.active or me.uv_layers.new()
 for f in me.polygons:
  axis=max(range(3),key=lambda j:abs(f.normal[j]))
  for k in f.loop_indices:
   v=me.vertices[me.loops[k].vertex_index].co
   uv.data[k].uv=(.5+v[(axis+1)%3]*.25,.5+v[(axis+2)%3]*.25)
 bm=bmesh.new();bm.from_mesh(me)
 bad=sum(1 for e in bm.edges if not e.is_manifold);bm.free()
 assert all(f.area>1e-10 for f in me.polygons),(id,ob.name,'area')
 assert not bad,(id,ob.name,bad)
 pos=ob.parent.location if egg else ob.location
 key=ob.name[4:].split('.')[0]
 vs=[vec(v.co*scale) for v in me.vertices]
 fs=[[ *f.vertices,me.materials[f.material_index].name[:6],int(f.use_smooth)] for f in me.polygons]
 rows.append([id,detail,key,len(vs),len(fs),bad,0])
 return [key,vec(pos*scale),vs,fs]
rows=[];totals=[]
for low in [False,True]:
 detail='Ligero' if low else 'Cerca'
 if low:b.ops.wm.open_mainfile(filepath=str(src/'Blender'/(name+'.blend')),use_scripts=False);s=b.context.scene
 s.frame_set(0)
 for rec in doc['huevos' if egg else 'mascotas']:
  id=rec['id_arte'];i=int(id[1:])
  if mode=='sample' and i!=1:continue
  groups={};level=rec.get('nivel',1)
  A,B=[c[1:] for c in rec['paleta'][:2]]
  coll=next(c for c in b.data.collections if c.name.startswith(id))
  if egg:improve_egg(coll)
  else:create_pet(coll)
  obs=[o for o in coll.objects if o.type=='MESH']
  for o in obs:polish(o)
  cap=([1800,900][low] if egg else doc['niveles'][level-1]['triangulos_ligero' if low else 'triangulos_modelo'])
  if i==13 and not egg:cap=min(cap,[3600,1600][low])
  limit(obs,cap)
  xs=[v.co.x+(o.parent.location.x if egg else o.location.x) for o in obs for v in o.data.vertices]
  scale=(1 if egg else rec['ancho_objetivo_studs']/(max(xs)-min(xs)))
  parts=[packed(o,scale) for o in obs]
  totals.append([id,detail,len(obs),count(obs),cap,round(scale*(max(xs)-min(xs)),3)])
  (dest/(id+detail+'.json')).write_text(json.dumps(parts,separators=(',',':')))
  top=next(o for o in coll.objects if o.parent is None)
  loc=top.location.copy();sc=top.scale.copy()
  top.location=(0,0,0);top.scale=(scale,)*3
  b.ops.object.select_all(action='DESELECT')
  for o in coll.objects:
   if 'Premio' not in o.name:o.select_set(True)
  b.ops.export_scene.gltf(filepath=str(dest/(id+detail+'.glb')),use_selection=True,export_animations=False,export_yup=True,export_cameras=False,export_lights=False)
  top.location=loc;top.scale=sc
 if mode!='sample':
  s.frame_set(0);b.ops.wm.save_as_mainfile(filepath=str(out/(name+detail+'.blend')),compress=True)
for n,header,items in [('Mallas','Arte,Detalle,Malla,Vertices,Tris,AristasNoManifold,Degeneradas',rows),('Totales','Arte,Detalle,Mallas,Tris,Tope,AnchoStuds',totals)]:
 with (out/(n+name+'.csv')).open('w',newline='',encoding='utf8') as file:
  w=csv.writer(file);w.writerow(header.split(','));w.writerows(items)
print(totals)
