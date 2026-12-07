import re
src=open('arch/vpr_arch_mem.xml').read()
f1=src.replace('<fc default_in_type="frac" in="0.5" out="0.25"/>','<fc in_type="frac" in_val="0.5" out_type="frac" out_val="0.25"/>')
f1=f1.replace('<fc default_in_type="frac" in="0.125" out="0.25"/>','<fc in_type="frac" in_val="0.125" out_type="frac" out_val="0.25"/>')
open('f1.xml','w').write(f1)
open('f2.xml','w').write(f1.replace(' is_non_clock_global="1"',''))
base=open('/home/kirill/OpenFPGA/openfpga_flow/vpr_arch/k4_N4_tileable_40nm.xml').read()
bi=base[base.index('<pb_type name="io">'):base.index('<pb_type name="clb">')]
s1=f1.index('<pb_type name="io">'); s2=f1.index('<pb_type name="clb">')
open('f3.xml','w').write(f1[:s1]+bi+f1[s2:])
