# Sesión

> Checkpoint local (fuera de Git): punto de continuación de la tarea en curso.

## Tarea activa

Cerrada: auditoría de logins fallidos como evento estructurado en el log. Commit pendiente del usuario.

## Último avance comprobado

- `log_login_failure(reason, email, provider)` en `core/logger.py`: emite `event=login_failed` con proveedor, motivo y email; nunca contraseñas ni tokens.
- Se llama en cada fallo de login: credenciales (usuario inactivo, password incorrecta, cuenta deshabilitada), Google, GitHub y Apple (token inválido, proveedor deshabilitado, cuenta deshabilitada).
- Se reemplazaron los warnings ad-hoc en español por el evento único.
- Tests nuevos con `caplog`: motivo, proveedor y email correctos; la contraseña no aparece en el log.

## Archivos tocados

- src/core/logger.py
- src/api/auth/service.py
- tests/test_auth.py
- DEVELOPMENT.md
- .baseline/session.md

## Pruebas ejecutadas y resultado real

- pytest: 102 tests, 101 pasan. Fallo preexistente: `test_apple_valid_token` (Apple inactivo por costos).

## Bloqueos

- Ninguno.

## Siguiente paso

- Pen testing (SQLi/XSS/CSRF).
- Fase 2 opcional: persistir los intentos en tabla para consultarlos desde el admin.
