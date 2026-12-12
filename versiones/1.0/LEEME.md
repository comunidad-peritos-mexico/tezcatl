# Tezcatl 1.0 — Adquisición forense

**Comunidad de Peritos en Informática Forense · PeritoMX Versión Azteca**

*Tezcatl* significa «espejo» en náhuatl: la imagen forense es un espejo fiel, bit a
bit, del indicio. Es un asistente gráfico en español que guía la adquisición forense
de un disco o memoria. Por dentro usa **dc3dd** como motor; en el dictamen se cita
así: *«Tezcatl 1.0 (Comunidad PeritoMX), motor dc3dd 7.2.646»*.

## Qué hace

1. **Nuevo caso**: cada adquisición empieza con un caso nuevo, en blanco.
   - **Registro de peritos** (alta, edición y baja): nombre completo, cédula
     profesional y teléfono de contacto. Sirve para varios peritos en el mismo
     equipo; se elige de una lista y recuerda al último que trabajó.
   - Datos del caso: número de caso o carpeta de investigación, autoridad
     solicitante, lugar, número de indicio, descripción y observaciones.
   - Al terminar, el botón **Iniciar nuevo caso** vuelve a empezar sin cerrar el
     programa.

   El registro se guarda en `~/.config/peritomx/peritos.json`, con permisos que solo
   permiten leerlo al usuario, porque contiene datos personales.
2. **Indicio**: muestra los discos con marca, modelo, número de serie y conexión.
   - **Nunca** permite elegir el disco donde está instalado PeritoMX.
   - Indica si el bloqueador de escritura funciona (🔒 solo lectura).
   - Puede activar además la protección por software (`blockdev --setro`).
   - Impide adquirir un disco con particiones montadas.
   - Guarda la identificación completa: `lsblk`, `udevadm`, `hdparm -I`,
     `hdparm -N` (áreas ocultas HPA) y `smartctl -i`.
3. **Destino**: revisa que haya espacio, que el destino no esté en el mismo disco de
   evidencia y, si el destino es FAT32, fragmenta la imagen automáticamente.
4. **Confirmación**: hay que escribir el nombre del dispositivo (por ejemplo `sdb`).
5. **Adquisición**: dc3dd con SHA-256 (y MD5 de complemento), con barra de progreso,
   velocidad y tiempo restante. Después recalcula el SHA-256 con una herramienta
   distinta de dc3dd (**segundo método**).
6. **Resultado**: «ADQUISICIÓN VERIFICADA» o el motivo del error, más la
   **constancia de adquisición** lista para imprimir o guardar en PDF.

## Archivos que genera

En una carpeta nueva `<caso>_IND-<indicio>_<fecha-hora>` dentro del destino:

| Archivo | Contenido |
|---|---|
| `<nombre>.dd` (o `.000`, `.001`…) | Imagen forense (solo lectura) |
| `dc3dd.log`, `hashes.log` | Bitácoras originales de dc3dd (solo lectura) |
| `identificacion_dispositivo.txt` | Salida de lsblk, udevadm, hdparm y smartctl |
| `constancia_adquisicion.html` | Constancia para imprimir, firmar y anexar |
| `datos_adquisicion.json` | Todos los datos en formato legible por máquina |
| `SHA256SUMS` | SHA-256 de cada archivo generado |

## Instalación

```bash
sudo ./instalar.sh
```

Aparecerá en el menú como **Tezcatl**. Al hacer clic derecho
tiene la opción **Modo práctica**. Para desinstalar: `sudo ./instalar.sh --quitar`.

## Modo práctica

Permite aprender sin un disco real: usa un archivo como si fuera la evidencia
(puede crear uno de 100 MB desde el asistente). La constancia sale marcada
**PRÁCTICA — NO VÁLIDA COMO EVIDENCIA**.

## Límites (honestidad técnica)

- No sustituye al **bloqueador de escritura físico**. `blockdev --setro` es un
  complemento.
- La constancia es un apoyo técnico. **No sustituye** el Registro de Cadena de
  Custodia (RCC) ni los formatos oficiales de la Guía Nacional de Cadena de
  Custodia.
- Genera imágenes en formato crudo (dd). Todavía no genera E01.
- Para discos muy dañados conviene usar `ddrescue`.

Licencia: GPL-3.0-or-later.
