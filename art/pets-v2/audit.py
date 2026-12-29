"""Compara GLB, CSV y fichas con el catálogo v2 de la raíz. Python 3."""
import csv, json, struct, re
from pathlib import Path
from collections import Counter
out=Path(__file__).resolve().parent
src=out.parents[1]/'BuildAWatch_Pets'
game=out.parents[1]/'game/src'
d=json.loads((src/'Coleccion.json').read_text(encoding='utf8'))
data=(game/'ReplicatedStorage/Shared/GameData.luau').read_text(encoding='utf8')
motion=(game/'StarterPlayer/StarterPlayerScripts/Client/PetMotion.luau').read_text(encoding='utf8')
def rows(key):
 with (out/(key+'.csv')).open(encoding='utf-8-sig') as f:
  return list(csv.DictReader(f))
def dictionary(key):
 return dict(re.findall(r'(\w+)="(\w+)"',motion.split('Motion.'+key+'={')[1].split('}')[0]))
def write(name,header,items):
 with (out/(name+'.csv')).open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.writer(f)
  w.writerow(header.split(','))
  w.writerows(items)
pets={r['id_arte']:r for r in d['mascotas']}
eggs={r['id_arte']:r for r in d['huevos']}
assert d['version']==2 and len(pets)==48 and len(eggs)==8
assert Counter(k for h in eggs.values() for k in h['opciones'])==Counter(pets.keys())
assert all(len(h['opciones'])==6 and len({pets[k]['nivel'] for k in h['opciones']})==5 for h in eggs.values())
total=0
seen=set()
for family in ('Huevos','Mascotas'):
 models=rows('Totales'+family)
 parts=rows('Mallas'+family)
 for detail in ('Cerca','Ligero'):
  check=Counter()
  for obj in rows('Revision'+family+detail):
   assert obj['resultado']=='OK' and int(obj['triangulos_evaluados'])<=20000
   check[obj['objeto'][:3]]+=int(obj['triangulos_evaluados'])
  for item in models:
   if item['Detalle']!=detail:continue
   k=item['Arte']
   tris=int(item['Tris'])
   visible=[p for p in parts if p['Arte']==k and p['Detalle']==detail]
   assert len(visible)==int(item['Mallas']) and sum(int(p['Tris']) for p in visible)==tris==check[k]
   assert not any(int(p['AristasNoManifold']) or int(p['Degeneradas']) for p in visible)
   low=detail=='Ligero'
   cap=(900 if low else 1800) if k in eggs else d['niveles'][pets[k]['nivel']-1]['triangulos_ligero' if low else 'triangulos_modelo']
   assert 0<tris<=int(item['Tope'])<=cap
   glb=(out/'export'/(k+detail+'.glb')).read_bytes()
   magic,v,size,count,kind=struct.unpack_from('<4sIII4s',glb)
   assert (magic,v,size,kind)==(b'glTF',2,len(glb),b'JSON')
   g=json.loads(glb[20:20+count])
   assert not g.get('cameras') and not g.get('animations')
   assert not any('Premio' in n.get('name','') for n in g['nodes'])
   faces=sum(g['accessors'][p['indices']]['count']//3 for m in g['meshes'] for p in m['primitives'])
   assert faces==tris,(k,detail,tris,faces)
   total+=faces
   seen.add((k,detail))
  print(family,detail,len(check),sum(check.values()),max(check.values()))
assert len(seen)==112
print('Total',total)
def field(obj,key):
 return re.search(key+r'\s*=\s*"([^"]+)"',obj)[1]
real={}
for pet in re.findall(r'\{[^{}]*id\s*=\s*"[^"]+"[^{}]*\}',data.split('GameData.Pets = {')[1].split('GameData.PetOrder')[0]):
 key=field(pet,'id')
 bonus=re.search(r'bonus\s*=\s*([0-9.]+)',pet)[1]
 real[key]=[field(pet,'name'),field(pet,'rarity'),'PlayerLogic.petBonus' if key=='supreme' else bonus]
assert len(real)==9
mapping=dictionary('real')
assert set(mapping)=={'cat','phoenix','titan'}
links=[]
for k,p in sorted(pets.items()):
 key=next((key for key,x in mapping.items() if x==k),'')
 if key:assert real[key][0]==p['nombre']
 links.append([k,p['nombre'],p['huevo'],p['rareza'],key,*real.get(key,['','','']),'Conectada' if key else 'Galería',p['mascara'],p['anclaje']])
for key,values in real.items():
 if key not in mapping:links.append(['','','','',key,*values,'Modelo anterior','',''])
shell=dictionary('shell')
for k,h in eggs.items():
 key=next((key for key,x in shell.items() if x==k),'')
 name=field(data.split('GameData.Eggs = {')[1].split(key+' = {')[1],'name') if key else ''
 links.append([k,h['nombre'],'','','',name,'','','Aspecto de '+key if key else 'Galería','',''])
write('Vinculos','Arte,Diseño,Grupo,Rareza propuesta,ID persistente,Nombre real,Rareza real,Bono base,Uso,PNG,Anclaje',links)
pngs=sorted((src/'Particulas').glob('*.png'))
assert len(pngs)==24
write('Texturas','Archivo,Propietario destino,ID publicado,Integración',[[p.name,'User 2311077683','','EditableImage local · sin subir'] for p in pngs])
