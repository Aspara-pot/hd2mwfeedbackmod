import struct
import hd2_archive as ar
def inspect_archive(blob,gpu,stream,require_alignment=False):
 assert len(blob)>=104
 magic,types,count=struct.unpack_from('<III',blob)
 assert magic==0xF0000011 and types>0 and count>0
 end=72+32*types+80*count;assert end<=len(blob)
 keys=set();main_ranges=[];gpu_ranges=[]
 type_counts={}
 for n in range(types):
  row=struct.unpack_from('<IIQIIII',blob,72+32*n);assert row[2]not in type_counts
  type_counts[row[2]]=row[3]
 actual={}
 for n in range(count):
  row=struct.unpack_from('<7Q6I',blob,72+32*types+80*n)
  hid,kind,offset,so,go=row[:5];length,sl,gl=row[7:10]
  assert (kind,hid)not in keys;keys.add((kind,hid));actual[kind]=actual.get(kind,0)+1
  assert end<=offset<=offset+length<=len(blob),f'resource data range: {offset}, {length}, {len(blob)}'
  if require_alignment:assert offset%16==0,f'generated archive alignment: {offset}'
  assert 0<=so<=so+sl<=len(stream)
  assert 0<=go<=go+gl<=len(gpu)
  if length:main_ranges.append((offset,offset+length))
  if gl:gpu_ranges.append((go,go+gl))
  if kind==ar.LUA_TYPE:
   body=blob[offset:offset+length]
   assert len(body)>=8 and struct.unpack_from('<II',body)==(len(body)-8,2)
 for ranges in (main_ranges,gpu_ranges):
  ranges.sort();assert all(x[1]<=y[0]for x,y in zip(ranges,ranges[1:]))
 assert type_counts==actual
 result=ar.read_archive(blob,gpu);assert set(result)==keys
 return result
