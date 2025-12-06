// Utility to fix common mojibake and double-question artifacts from DB/backend
export default function fixEncoding(s) {
  if (!s || typeof s !== 'string') return s;
  if (!(s.includes('Ã') || s.includes('\u00c3') || s.includes('?'))) return s;
  try {
    const unescaped = typeof escape === 'function' ? decodeURIComponent(escape(s)) : s;
    return unescaped;
  } catch (e) {
    let t = s
      .replace(/Ã¡/g, 'á').replace(/Ã©/g, 'é').replace(/Ã­/g, 'í')
      .replace(/Ã³/g, 'ó').replace(/Ãº/g, 'ú').replace(/Ã±/g, 'ñ')
      .replace(/Ã/g, 'Á').replace(/Ã‰/g, 'É').replace(/Ã“/g, 'Ó')
      .replace(/Â´/g, "'");

    const map = [
      [/gesti\?\?n/gi, 'gestión'],
      [/ocupaci\?\?n/gi, 'ocupación'],
      [/dise\?\?o/gi, 'diseño'],
      [/m\?\?vil/gi, 'móvil'],
      [/c\?\?digo/gi, 'código'],
      [/aplicaci\?\?n/gi, 'aplicación'],
      [/ni\?\?os/gi, 'niños'],
      [/b\?\?sicos/gi, 'básicos'],
      [/anal\?\?tica/gi, 'analítica'],
      [/miner\?\?a/gi, 'minería'],
      [/gesti\?\?o/gi, 'gestión']
    ];
    map.forEach(([re, rep]) => { t = t.replace(re, rep); });
    t = t.replace(/\?\?+/g, 'ó');
    return t;
  }
}
