import re
src=open('f1.xml').read()
# Добавляем в тайл EMPTY те же пины, что у pb_type EMPTY
src=re.sub(r'(<tile name="EMPTY"[^>]*>.*?<site pb_type="EMPTY"/>\s*</equivalent_sites>)',
           r'\1\n        <input name="dummy" num_pins="1"/>\n        <output name="dummy_out" num_pins="1"/>',
           src, flags=re.S)
open('f7.xml','w').write(src)
print('f7.xml создан, пины EMPTY в тайле:', 'name="dummy"' in src[src.index('<tile name="EMPTY"'):])
