import re
base=open('/home/kirill/OpenFPGA/openfpga_flow/vpr_arch/k4_N4_tileable_40nm.xml').read()
mem=open('arch/vpr_arch_mem.xml').read()
i1=base.index('<switchlist>'); i2=base.index('</switchlist>')
j1=mem.index('<switchlist>'); j2=mem.index('</switchlist>')
out=base[:i1]+mem[j1:j2]+base[i2:]
n=out.count('<mux name="0"/>')
print('вхождений <mux name="0"/>:', n)
out=out.replace('<mux name="0"/>','<mux name="mux_mr_1k"/>')
out=out.replace('Rmetal="101" Cmetal="22.5e-15"','Rmetal="101.25" Cmetal="2.22565e-14"')
open('g1.xml','w').write(out)
print('mux_mr_1k в сегменте:', '<mux name="mux_mr_1k"/>' in out)
out2=re.sub(r'(<segment name="L4"[^>]*?)freq="1\.000000"', r'\1freq="0.800000"', out)
l16='''    <segment name="L16" length="16" freq="0.200000" type="unidir"
             Rmetal="101.25" Cmetal="2.22565e-14">
      <mux name="mux_mr_1k"/>
      <sb type="pattern">1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1</sb>
      <cb type="pattern">1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1</cb>
    </segment>
'''
out2=out2.replace('</segmentlist>', l16+'</segmentlist>')
open('g2.xml','w').write(out2)
print('L16 в g2:', '<segment name="L16"' in out2)
