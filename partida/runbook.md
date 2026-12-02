# Runbook — API 503 en Empresa de traducción

## Síntoma

La aplicación de la Empresa de traducción responde con HTTP 503 en `/api/health`. Los usuarios no pueden confirmar si el servicio está disponible; no se deben enviar documentos de clientes mientras se revisa el incidente.

## Verificación

Desde `partida`, ejecutar `docker compose ps` y revisar si `app` y `db` están activos. Consultar `docker compose logs --tail 50 app` y `docker compose logs --tail 50 db` para identificar errores recientes. Confirmar que la base de datos aparezca saludable y probar de nuevo la ruta a través del proxy. No copiar contraseñas ni datos privados en la bitácora.

## Acciones

Si la base no está saludable, revisar sus registros y el espacio disponible; no borrar el volumen `datos`. Si `app` se detuvo, conservar primero los registros y después ejecutar `docker compose up -d app`. Volver a consultar `/api/health` y comprobar que el servicio responda correctamente. No quitar migraciones ni cambiar credenciales durante el diagnóstico.

## Escalamiento

Si persiste el 503, avisar a la persona administradora del sistema con la hora, la versión desplegada y los mensajes relevantes de los registros, ocultando secretos. Indicar si la base está saludable y qué acciones se intentaron. No adjuntar archivos ni información de clientes.

## Cierre

Confirmar que `/api/health` devuelve HTTP 200, que `app` y `db` están estables y que el proxy permite acceder al servicio. Registrar la causa, la solución y la hora de recuperación en la bitácora; informar al equipo de traducción que el sistema está disponible.
