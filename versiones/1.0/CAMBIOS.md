# Tezcatl — historial de versiones

## 1.0 — 11/12/2026
Primera versión, «Adquisición forense guiada», de la Comunidad PeritoMX.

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
