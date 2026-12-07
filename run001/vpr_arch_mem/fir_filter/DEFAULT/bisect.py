import copy, xml.etree.ElementTree as ET
B='/home/kirill/OpenFPGA/openfpga_flow/vpr_arch/k4_N4_tileable_40nm.xml'
M='arch/vpr_arch_mem.xml'
def g(r,t,n=None):
    for e in r.findall(t):
        if n is None or e.get('name')==n: return e
mem=ET.parse(M).getroot()
for t in ['device','switchlist','segmentlist','layout','tiles','complexblocklist']:
    b=ET.parse(B).getroot(); bm=g(b,t); mm=g(mem,t)
    if bm is None or mm is None: print(t,'- нет секции'); continue
    if ET.tostring(bm)==ET.tostring(mm): print(t,'- идентична'); continue
    i=list(b).index(bm); b.remove(bm); b.insert(i,copy.deepcopy(mm))
    ET.ElementTree(b).write('hyb_%s.xml'%t); print('создан hyb_%s.xml'%t)
cb=g(mem,'complexblocklist')
for n in ['io','clb','EMPTY']:
    mp=g(cb,'pb_type',n)
    if mp is None: continue
    b=ET.parse(B).getroot(); c=g(b,'complexblocklist'); bp=g(c,'pb_type',n)
    if bp is None: print('pb',n,'- нет в базе'); continue
    i=list(c).index(bp); c.remove(bp); c.insert(i,copy.deepcopy(mp))
    ET.ElementTree(b).write('hyb_pb_%s.xml'%n); print('создан hyb_pb_%s.xml'%n)
