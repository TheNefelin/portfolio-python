# Sesión

> Checkpoint local (fuera de Git): punto de continuación de la tarea en curso.

## Tarea activa

Cerrada: contrato API/front sincronizado y duplicados con 409. Commits pendientes del usuario.

## Último avance comprobado

- `DuplicateNameError` ahora extiende `ConflictProblem`: crear/actualizar con nombre repetido responde 409 (antes 400).
- Los DTO de `Language`, `Technology`, `UrlGrp` y `Url` exponen `created_at`/`updated_at`, que el front ya mostraba en los listados.
- `_relations_options` de project carga esos timestamps con `load_only` (evita `MissingGreenlet`).
- Front: `ProjectModel` refleja `ProjectResponse` (sin `language_ids`/`technology_ids` heredados del request) y el nombre de proyecto admite 100 caracteres, como la BD.
- `validate_roles` sí está implementada en `core/startup.py` y corre en el lifespan.

## Archivos tocados

- portfolio-python: src/core/exceptions.py, src/schemas/dtos.py, src/api/project/repository.py, tests/test_{project,language,technology,url,url_grp}.py, DEVELOPMENT.md
- portfolio-angular: src/app/features/*/models/*.ts, project-form-component.{ts,html}, angular.json, DEVELOPMENT.md

## Pruebas ejecutadas y resultado real

- pytest: 100 tests, 99 pasan. Fallo preexistente: `test_apple_valid_token` (Apple inactivo por costos), no relacionado con estos cambios.
- pnpm lint: limpio. pnpm build: OK, sin warning de budget. pnpm test --watch=false: 58 archivos, 97/97.

## Bloqueos

- Ninguno.

## Siguiente paso

- Pen testing (SQLi/XSS/CSRF) y auditoría de logins fallidos.
- Verificación de email en el registro (fase 2).
