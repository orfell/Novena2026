# Opcional: ejecutar solo después de modificar los JSON. No necesario para abrir la Novena.
from pathlib import Path
import json
root = Path(__file__).resolve().parent
files = ['presentacion', 'reflexiones', 'oraciones', 'gozos', 'ofrecimiento', 'intenciones', 'consideraciones', 'vela']
data = {f: json.loads((root / 'data' / (f+'.json')).read_text(encoding='utf-8-sig')) for f in files}
(root/'assets/js/contenidos-locales.js').write_text('// Copia local de los JSON.\nwindow.NOVENA_CONTENT = '+json.dumps(data, ensure_ascii=False, indent=2)+';\n', encoding='utf-8')
print('Contenidos locales actualizados.')
