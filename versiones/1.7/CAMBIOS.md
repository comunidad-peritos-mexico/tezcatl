# Tezcatl — historial de versiones

## 1.7 — 11/12/2026
Corrección de fallas (revisión antes de subir la versión).

Copia congelada: `versiones/1.7/` · SHA-256 del programa `tezcatl`:
`2fe6308d35812b47714dad5fa3ae84cd8c5592ac9129018cfd4e3b657855001f`

- **Visor:** al cerrarlo durante la verificación, la verificación se detiene (antes
  seguía leyendo la copia por detrás) y queda en la bitácora; no se puede cerrar
  durante una extracción, para que la constancia quede completa.
- **Validar Tezcatl:** no se puede cerrar a media autoprueba (el informe quedaba
  incompleto).
- **Extracción:** si un archivo no se puede escribir (destino lleno, etc.) se
  registra el error en ese archivo y se sigue con los demás (antes se detenía todo).
  Aviso previo si el destino es FAT32 y hay archivos de 4 GB o más.
- **Pantallas chicas (laptops 1366×768):** las ventanas se ajustan a la pantalla y
  las páginas se desplazan en lugar de aplastarse (antes desaparecían botones).
- **Probar bloqueador:** ofrece desmontar el medio de prueba si el sistema lo abrió
  solo.
- **Visor sin particiones reconocidas:** ya no falla al pulsar «Extraer».
- Sin cambios en la adquisición ni en los hashes. Hay que **volver a validar**.

## 1.6 — 11/12/2026
Ver la copia y extracción forense de archivos.

Copia congelada: `versiones/1.6/` · SHA-256 del programa `tezcatl`:
`3641bab7b461dcb65d283b97c170f6e632aaf148b1f2597b2fe773470bc589f9`

- **Ver la copia (solo lectura):** botón «Ver contenido de la copia» al terminar,
  «Ver una copia ya hecha…» en el inicio y `tezcatl --ver` (también en el menú, clic
  derecho). Lee la imagen con The Sleuth Kit **sin montarla**.
  - Antes de mostrar nada **verifica el SHA-256** contra la constancia.
  - Particiones, carpetas y archivos, incluidos **borrados** (en rojo) y flujos ADS.
  - **Metadatos** de cada archivo: 4 fechas (modificado, accedido, cambio, creado),
    tamaño, inodo/MFT y la salida completa de `istat`.
  - **Vista previa** de fotos, textos y volcado hexadecimal.
- **Extracción forense de archivos** (uno, varios o carpetas completas) a otra
  carpeta u otra USB: cada archivo con SHA-256 y MD5 calculados al extraer, sus
  metadatos, fechas originales de modificación y acceso, solo lectura, `SHA256SUMS`,
  `extraccion.json`, `bitacora.txt` y **constancia de extracción** (caso, perito,
  motivo, copia de origen y su hash verificado, tabla de archivos).
- **Trazabilidad:** bitácora del visor en
  `~/Expedientes/Registros técnicos/Tezcatl/visor/` (apertura, verificación,
  extracciones y cierre).
- No se permite extraer si la copia no coincide con su hash.
- Sin cambios en la adquisición. Hay que **volver a validar**.

## 1.5 — 11/12/2026
Qué puede copiar.

Copia congelada: `versiones/1.5/` · SHA-256 del programa `tezcatl`:
`519a236e2759c6ed18e2334de5a3cf610b57c3e141f053719d2a2113ced71ac2`

- En la pantalla de inicio, recuadro **«Qué puede copiar / Qué NO puede copiar»**:
  discos duros, SSD, USB y tarjetas SD/microSD (incluida la microSD de un celular,
  con lector con bloqueador); NO la memoria interna de un celular (herramientas de
  Telefonía de PeritoMX; NIST SP 800-101r1 §3.1), ni RAM, ni la nube.
- Textos del inicio más cortos para que no se corten.
- Sin cambios en el procedimiento. Hay que **volver a validar**.

## 1.4 — 11/12/2026
Memorias USB y discos conectados con el programa abierto.

Copia congelada: `versiones/1.4/` · SHA-256 del programa `tezcatl`:
`0eb3fc3831a7280e46e725ce082094e36f23f683518fcc9cbb45c064a9da76da`

- La lista de dispositivos **se actualiza sola** (cada 2 s) al conectar o desconectar
  un dispositivo; antes había que pulsar «Actualizar lista». Conserva la selección y,
  si hay un solo dispositivo posible, lo selecciona.
- Botón **Desmontar el dispositivo seleccionado** (udisksctl, sin contraseña) cuando
  el sistema abrió la memoria automáticamente al conectarla.
- La constancia asienta el **montaje previo**: dónde estaba montado, que Tezcatl lo
  desmontó y, si no había bloqueador, que el montaje automático pudo escribir
  metadatos.
- Sin cambios en el procedimiento de copia y hash. Hay que **volver a validar**.

## 1.3 — 11/12/2026
Perito y caso más visibles.

Copia congelada: `versiones/1.3/` · SHA-256 del programa `tezcatl`:
`16dd276d34cb8966f2974a75b4c86579e5a976648cfa4c40fc660f84c3064788`

- En la pantalla de inicio, recuadro **«Perito y caso — por aquí se empieza»** con
  los peritos registrados, el botón **Alta de perito…** y el botón verde
  **Abrir nuevo caso**. El botón Siguiente del inicio ahora dice «Abrir nuevo caso».
- **Validar Tezcatl** y **Probar bloqueador** tienen su propio «Alta de perito…»; el
  informe del bloqueador registra al perito que hizo la prueba.
- «Nuevo caso» muestra los peritos dados de alta desde cualquier pantalla.
- Ventana un poco más alta para que no se corte el texto.
- Sin cambios en el procedimiento forense. Como el programa cambió, hay que
  **volver a validar**.

## 1.2 — 11/12/2026
Icono propio y menú.

Copia congelada: `versiones/1.2/` · SHA-256 del programa `tezcatl`:
`5730f3002bbebfc448f5df3f1deb36233649d8858a742996b72192b7288ba1ac`

- **Icono propio** (`icono/tezcatl.svg` y PNG de 16 a 256 px): espejo de obsidiana
  con el disco y su reflejo idéntico, medallón de oro con greca y listón tricolor,
  al estilo de los iconos de PeritoMX.
- Aparece en el menú **PeritoMX → Adquisición forense → Tezcatl**, junto a dc3dd,
  ewfacquire y Guymager.
- `instalar.sh` instala y desinstala también el icono.
- Sin cambios en el procedimiento forense respecto de 1.1. Como el SHA-256 del
  programa cambió, hay que **volver a validar** («Validar Tezcatl…»).

## 1.1 — 11/12/2026
Control de calidad: atiende las 6 prioridades altas de `CUMPLIMIENTO.md`.

Copia congelada: `versiones/1.1/` · SHA-256 del programa `tezcatl`:
`8ec6a9ec7fb7512b4c9451524a41a1bb88315ebfac51688d4f966f129478b801`

- **Validación de la herramienta** (botón «Validar Tezcatl…»): autoprueba con un
  conjunto de referencia de 32 MiB y hash conocido (P1–P7: adquisición, verificación,
  segundo método, fragmentos, detección de alteración, bitácora y exclusión del disco
  del sistema). Genera un informe con los campos de SWGDE 18-Q-001 §6 en
  `~/Expedientes/Registros técnicos/Tezcatl/validaciones/`. La validación queda ligada
  al SHA-256 exacto del programa: si el programa cambia, hay que repetirla.
- **Prueba del bloqueador de escritura** (botón «Probar bloqueador…»): registra
  modelo, serie y firmware; intenta escribir un sector en un medio de prueba y
  comprueba que se rechazó y que el medio no cambió (SWGDE 18-Q-001 §5.1.1.1). Exige
  repetir la prueba si cambia el firmware. Informe en
  `~/Expedientes/Registros técnicos/Tezcatl/bloqueadores/`.
- En el indicio se elige el **bloqueador utilizado**; si no tiene prueba aprobada,
  avisa y queda asentado.
- **Nuevo hash del original al terminar** (NIST SP 800-86 §4.2.2): vuelve a leer el
  indicio; si el hash no coincide con el inicial, la adquisición sale «NO COINCIDE».
- **Disco de destino identificado** (marca, modelo, serie, capacidad y conexión) en el
  destino, la confirmación y la constancia.
- **Áreas ocultas HPA y DCO** (`hdparm -N` y `hdparm --dco-identify`): si hay, avisa y
  lo asienta; no las elimina para no modificar el disco.
- **Errores de lectura** de dc3dd listados en la constancia.
- La constancia agrega: SHA-256 del programa, estado de la validación, bloqueador con
  su prueba, HPA, DCO, disco de destino y hash final del indicio.

## 1.0 — 11/12/2026
Primera versión, «Adquisición forense guiada», de la Comunidad PeritoMX.

Copia congelada: `versiones/1.0/` · SHA-256 del programa `tezcatl`:
`2a9e8d443e7e2f02c8101a674180b0eba15adc387abd5465eb1131f9fbc27443`

- Nuevo caso al inicio, con registro de peritos (alta, edición y baja): nombre,
  cédula profesional y teléfono de contacto.
- Selección del indicio: nunca deja elegir el disco del sistema; detecta el
  bloqueador y puede activar `blockdev --setro`; identifica el disco con hdparm
  (incluido HPA) y smartctl.
- Revisa el destino: espacio libre, que no esté en el mismo disco del indicio y
  fragmentación automática en FAT32.
- Adquisición con dc3dd: SHA-256 (más MD5 o SHA-512) y verificación de la copia.
- Segundo método independiente: SHA-256 recalculado con OpenSSL.
- Constancia de adquisición imprimible, datos en JSON y SHA256SUMS.
- Modo práctica con archivo de imagen.

Pendientes según la revisión de cumplimiento: ver `CUMPLIMIENTO.md`.
