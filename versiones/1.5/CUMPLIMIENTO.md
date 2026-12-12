# Revisión de cumplimiento — Tezcatl

> **Actualización Tezcatl 1.1 (11/12/2026):** las prioridades altas 1 a 6 quedaron
> atendidas (ver tabla «Atendido en 1.1»). Siguen pendientes las prioridades media
> y baja (7 a 16).

## Atendido en 1.1

| # | Requisito | Cómo lo atiende Tezcatl 1.1 |
|---|---|---|
| 1 | Validación de la herramienta (SWGDE 18-Q-001 §5.6 y §6) | Autoprueba P1–P7 con conjunto de referencia de hash conocido; informe con propósito, quién, fecha, procedimiento, datos y resultado esperado, resultados, anomalías y limitaciones; ligada al SHA-256 del programa y citada en la constancia. *Falta que la haga alguien independiente del desarrollador (casilla en el informe).* |
| 2 | Prueba del bloqueador (§5.1.1.1) | Intento de escritura en medio de prueba, comparación de hash antes y después, registro de modelo, serie y firmware; se repite si cambia el firmware. |
| 3 | Hash del original al terminar (NIST 800-86 §4.2.2) | Segunda lectura del indicio con dc3dd; debe coincidir para «VERIFICADA». |
| 4 | Identificar el disco de destino | Marca, modelo, serie, capacidad y conexión en destino, confirmación y constancia. |
| 5 | DCO además de HPA | `hdparm --dco-identify`; aviso y asiento en la constancia. |
| 6 | Errores de lectura legibles | Lista de errores de dc3dd en la constancia, además del número de sectores reemplazados. |

---

Revisión original (versión 1.0):

Fecha de revisión: 11/12/2026. Fuentes: Biblioteca de la Comunidad
(`~/Biblioteca/Libros de la IA/COMPUTACIÓN E INFORMÁTICA FORENSE/` y
`~/Biblioteca/Material Informatico/`).

**Conclusión:** el núcleo técnico cumple (imagen completa, hash SHA-256 verificado,
segundo método, solo lectura, registro reproducible). Faltan sobre todo
(1) la **validación de la herramienta** y la **prueba del bloqueador**, y
(2) la **documentación con la estructura del RCC** oficial y del kit de custodia.

## 1. Lo que ya cumple

| Requisito | Fuente |
|---|---|
| Integridad: información «completa e inalterada» | Código de Comercio, art. 93 bis fr. I; art. 49 |
| Imagen completa bit a bit | SWGDE 17-F-002 §7.1; NIST SP 800-86 §4.2.1 |
| Hash aprobado por NIST, más verificación y comparación | SWGDE 17-F-002 §8-9; SWGDE 06-F-001; INTERPOL §5.1.1 |
| Verificación con dos herramientas | INTERPOL §3.4 |
| Registro que permite repetir el proceso (orden exacta, versiones, hora con zona) | ACPO principio 3; SWGDE 17-F-002 §4 |
| No alterar el original, copia con hash, bitácora auditable | *Datos conservados* (2025), Metodología, pp. 76-77 |
| Formato raw con metadatos e integridad aparte | SWGDE 17-F-002 §4; PADF pp. 41-42 |

## 2. Faltantes, por prioridad

### Prioridad alta (pesan ante el tribunal)
1. **Validación de la herramienta.** Hace falta una autoprueba con una imagen de
   referencia de hash conocido y un informe con los campos de SWGDE 18-Q-001 §6. La
   prueba se repite en cada versión, la hace alguien distinto del desarrollador, y la
   constancia cita ese informe. Fuentes: SWGDE 17-F-002 §4; 18-Q-001 §5.1.2.1 y §5.6;
   INTERPOL §3.4; RFC 3227 §5. *Código de Comercio art. 1298-A: el valor probatorio
   depende de «la fiabilidad del método».*
2. **Probar que el bloqueador funciona.** Hacer una prueba de escritura sobre un medio
   de prueba (nunca sobre la evidencia) y registrar modelo y firmware del bloqueador y
   el resultado. Fuentes: SWGDE 17-F-002 §6-7.1; 18-Q-001 §5.1.1.1; NIST 800-86 §4.2.2;
   Kit p. 12; Errores p. 6.
3. **Hashear el original otra vez al terminar** y comparar, para demostrar que la
   adquisición no lo alteró. Fuente: NIST 800-86 §4.2.2.
4. **Identificar el disco de destino** (modelo, serie, capacidad, sistema de archivos)
   y pedir que se confirme. Fuentes: Errores p. 7; Kit p. 12; INTERPOL Anexo F, campo 25.
5. **Revisar el DCO** además del HPA, y avisar en la constancia si hay áreas ocultas.
   Fuentes: SWGDE 17-F-002 §8; INTERPOL §5.1.2.3.
6. **Errores de lectura legibles:** rangos de sectores no leídos y casillas
   «verificada sí/no» y «errores sí/no». Fuentes: SWGDE 17-F-002 §9; Errores p. 8;
   INTERPOL Anexo F, campos 28-29.

### Prioridad media (documentación y cadena de custodia)
7. **Constancia con la estructura del RCC oficial** (Guía Nacional de Cadena de
   Custodia, Anexo 1, pp. 34-36): No. de referencia; institución, folio, lugar,
   fecha y hora; inicio (localización, descubrimiento o aportación); 1 Identidad;
   2 Documentación (escrito, fotográfico, croquis); 3 Recolección (manual o
   instrumental); 4 Embalaje; 5 Servidores públicos (nombre, institución y cargo,
   etapa, firma); 6 Traslado; **7 Continuidad y trazabilidad** (fecha y hora de la
   entrega-recepción, quién entrega, quién recibe, actividad o propósito, lugar de
   permanencia, observaciones).
8. **Cargo o institución del perito** en el registro de peritos. Fuentes: RCC rubro 5;
   SWGDE 17-F-002 §9.
9. **Fotografías** con hash, o el campo «fotos sí/no» con su motivo. Fuentes: Guía
   Nacional CC; SWGDE 17-F-002 §9; Kit p. 7.
10. **Fichas del kit:** registro de adquisición (p. 12), registro de hashes (p. 13),
    **manifiesto de archivos** con tamaño y hash (p. 14), **etiqueta de evidencia**
    (p. 8) y checklist de cierre (p. 15).
11. **Observación automática** cuando haya sectores dañados, hash distinto o falta de
    protección, para pasarla al RCC. Fuente: Guía Nacional CC, «pérdida, alteración o
    contaminación».
12. **Reloj:** desfase medido frente a UTC y un campo para la hora del BIOS o equipo de
    origen. Fuentes: RFC 3227 §2; INTERPOL Anexo F, campos 10-11; Errores p. 10.
13. **Lo que no se adquirió:** dejar escrito que no se adquirió memoria RAM y avisar si
    el volumen está cifrado (BitLocker, LUKS). Fuentes: RFC 3227 §2.1; SWGDE 17-F-002
    §4.2 y §7.3.

### Prioridad baja (opcional)
14. Segunda copia simultánea o copia de trabajo verificada (SWGDE 17-F-002 §10).
15. Sello de tiempo RFC 3161 (NOM-151-SCFI-2016, Ap. A) o firma electrónica
    (Código de Comercio art. 97) sobre SHA256SUMS. Obligatorio solo en materia mercantil.
16. Formato E01. Preparar o borrar el medio de destino, solo cuando se clone a disco.

## 3. Fuentes que no se pudieron revisar

- **«Peritaje Informático y Evidencia Digital: guía práctica para México»** y
  **«Declaración del perito en juicio oral»**: el cuerpo de ambos está en imágenes.
  Solo se leyó el índice.
- No están en la Biblioteca: **CNPP**, **Código Penal Federal** e
  **ISO/IEC 27037 / NMX-I-27037**.
