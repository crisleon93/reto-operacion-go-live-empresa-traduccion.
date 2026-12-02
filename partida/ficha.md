# Ficha de misión — Empresa de traducción

| Dato | Valor |
|---|---|
| Dominio | Empresa de traducción |
| Identificador (slug) | `empresa-de-traduccio` |
| Base de datos | `empresa_de_traduccio` |
| Usuario dueño de la base | `empresa_de_traduccio_app` |
| Contraseña de la base | está en `compose.yaml` (misión 6: sácala de ahí) |
| Tu app a través del proxy | http://empresa-de-traduccio.localhost:8416 |
| Marcador web | http://marcador.localhost:8416 |
| Registro de imágenes | `localhost:9416` |
| Rol de respaldo (misión 6) | `respaldo_empresa_de_traduccio` |
| Repositorio restic (misión 6) | `respaldos/restic` (contraseña: `RESTIC_PASSWORD` en `.env`) |
| Rotación de logs (misión 8) | `max-size: 10m`, `max-file: 3` |
| Incidente del runbook (misión 8) | la app responde 503 en /api/health |
