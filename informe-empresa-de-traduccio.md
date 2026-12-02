# Informe Operación Go-Live — Empresa de traducción

- Slug: `empresa-de-traduccio`
- Inicio: 2026-12-02 14:58 · Informe: 2026-12-02 16:30
- XP: 1100 · Nivel: Guardián del Go-Live
- RTO del jefe: 0 min 3 s
- Huella de la base: 33312a46f398a4fc
- Volumen de datos creado: 2026-12-02T20:01:58Z

| # | Misión | Semana | Superada | Pistas |
|---|---|---|---|---|
| 1 | Reconocimiento | S1 | 2026-12-02 15:36 | 0 |
| 2 | Datos del dominio | S2 | 2026-12-02 15:41 | 0 |
| 3 | Liberación | S4 | 2026-12-02 15:45 | 0 |
| 4 | Dominio y proxy | S3 | 2026-12-02 15:48 | 0 |
| 5 | Configuración y pruebas | S5 | 2026-12-02 15:53 | 0 |
| 6 | Seguridad y respaldo | S6 | 2026-12-02 16:14 | 0 |
| 7 | Despliegue con rollback | S7 | 2026-12-02 16:21 | 0 |
| 8 | Mantenimiento | S8 | 2026-12-02 16:23 | 0 |
| 9 | Jefe final | S1-S8 | 2026-12-02 16:27 | 0 |

## Insignias

- 🛰️ Explorador
- 🧬 Arquitecto de datos
- 📦 Liberador
- 🌐 Domador de DNS
- 🩺 Médico de guardia
- 🔐 Guardián de secretos
- ⏪ Viajero en el tiempo
- 🧰 Mecánico
- 👾 Matajefes
- 🎯 Francotirador (3 misiones sin pistas)
- ⚡ Relámpago (jefe en menos de 10 min)
- 🔎 Auditor (auditoría de dependencias)
- 📓 Cronista (bitácora completa)

## Bitácora — Empresa de traducción

Escribe en cada sección al menos 15 palabras **tuyas** sobre lo que hiciste, con datos de tu
dominio. Las líneas que empiezan con `>` son la guía y no cuentan. `./reto verificar` no da
por superada una misión con su sección vacía.

### Misión 1 — Reconocimiento

> ¿Tu máquina cumple los requisitos? ¿Qué recurso es el más justo y qué pasaría con el sistema de tu dominio en temporada alta?
El verificador confirmó que el equipo cumple los requisitos q se tenian establecidos. Tiene Ubuntu 26.04, Docker 29.5.2, memoria y espacio suficientes. Para esta empresa de traducción, revisaré el almacenamiento cuando aumenten los documentos y las copias

### Misión 2 — Datos del dominio

> ¿Qué tabla creaste y por qué es la entidad central de tu dominio? ¿Cómo comprobarías que una migración real no perdió filas?
Para mi empresa de traducción hice la tabla proyectos_traduccion. Allí guardo los idiomas, el estado y la fecha de entrega de cada proyecto. Usé datos inventados, no información de clientes reales.
### Misión 3 — Liberación

> ¿Qué trampa encontraste al construir o arrancar la versión 1.0.0? ¿Cómo la diagnosticaste?
Corregí la ruta de la migración para que la aplicación encontrara los datos de mis proyectos de traducción. Después construí y arranqué la versión 1.0.0.
### Misión 4 — Dominio y proxy

> ¿Qué estaba mal en el proxy? ¿Qué nombre de dominio real usarías para tu sistema y qué registro DNS crearías?
El proxy enviaba las solicitudes a un puerto incorrecto. Lo cambié al puerto 8000 y comprobé que la dirección de mi empresa de traducción responde correctamente.
### Misión 5 — Configuración y pruebas

> ¿Por qué el contenedor no estaba sano? ¿Qué prueba de humo agregarías para tu dominio?
Quité la comprobación de salud que consultaba una ruta incorrecta. Después probé la aplicación desde el nombre de mi empresa de traducción y todas las pruebas pasaron.
### Misión 6 — Seguridad y respaldo

> ¿Dónde quedó la contraseña y por qué ahí? ¿Por qué el rol de respaldo no puede escribir? ¿Cada cuánto respaldarías los datos de tu dominio?
Guardé la clave de la base en .env, creé un rol que solo puede leer los datos y confirmé que restic guardó una copia cifrada.

### Misión 7 — Despliegue con rollback

> ¿Qué falló en la 1.0.1? ¿Cuánto tardaste en volver a la 1.0.0 y cómo lo harías más rápido la próxima vez?
Publiqué las versiones 1.0.0 y 1.0.1. La última falló porque intentó crear una columna que ya existía; retiré la migración fallida y volví a 1.0.0 desde el registro.

### Misión 8 — Mantenimiento

> ¿Por qué esos límites de logs? ¿Qué tarea de mantenimiento programarías cada semana para tu sistema?
Configuré la rotación de logs de 10m y tres archivos para la app. Escribí pasos para revisar el 503 de /api/health, comprobar la base y escalar sin exponer datos de clientes.

### Misión 9 — Jefe final

> ¿Cuánto fue tu RTO? ¿Cuántos datos habrías perdido si el respaldo fuera de ayer? ¿Qué cambiarías del plan de respaldo?
Restauré desde la instantánea restic creada antes del incidente y confirmé que la huella coincide. El RTO fue de 0 min 3 s. Si el respaldo fuera de ayer, podrían perderse cambios de ese día; programaría copias diarias y antes de cada despliegue.

Sello: 4269cb308b737ed919e806c2dde89fd2
