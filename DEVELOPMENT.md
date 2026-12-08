# Desarrollo — portfolio-python

> Memoria del proyecto: decisiones y estado que deben sobrevivir a cada sesión.
> Marca el **estado** de cada decisión (`Aceptado`, `Pendiente`); lo desconocido se anota, no se inventa.
> Reemplaza el estado caducado en vez de acumular un diario de cada sesión.

## Mapa del proyecto

| Área / tema | Dónde mirar | Cuándo leerlo |
|---|---|---|
| API y rutas | `src/main.py`, `src/api/*/routes.py` | al tocar endpoints, CORS o middleware |
| Auth | `src/api/auth/` (routes, service, repository, google_service), `src/core/security.py`, `src/models/auth_models.py` | al tocar login, refresh, roles o la API key |
| Esquema de auth | `postgre_auth.sql` | al cambiar tablas de usuario |
| Lógica de negocio | `src/api/*/service.py` | al cambiar validaciones, paginación o imágenes |
| Persistencia | `src/api/*/repository.py`, `src/models/models.py` | al cambiar consultas, entidades o atomicidad |
| Contratos request/response | `src/schemas/dtos.py`, `src/schemas/auth_dtos.py` | al cambiar DTOs o paginación |
| Configuración y BD | `src/core/config.py`, `src/core/database.py`, `.env.example` | al agregar variables o cambiar la conexión |
| Errores de dominio | `src/core/exceptions.py` | al agregar o cambiar errores |
| Imágenes | `src/core/cloudinary.py`, `src/core/image.py` | al tocar subida, borrado o URLs |
| Esquema y datos | `postgre_schema.sql`, `postgre_seed.sql`, `repopulate_db.py` | al cambiar tablas, columnas o seed |
| Tests | `tests/`, `pytest.ini` | al agregar cobertura; `live` se excluye por defecto |
| Despliegue local/Vercel | `run.py`, `vercel.json`, `README.md` | al cambiar el arranque o el runtime |

## Arquitectura

API FastAPI por feature. Cada feature vive en `src/api/<feature>/` y expone `routes.py`, `service.py` y `repository.py`.

**Estilo de código:** indentación de 2 espacios (no 4). Todos los archivos `.py` del proyecto usan 2 espacios. Verificar con `grep -P '^\t'` o inspeccionar un archivo existente antes de escribir uno nuevo.

- **Flujo:** `routes → service → repository`.
- **Repository:** única capa que conoce SQLAlchemy y la única que hace commit.
- **Service:** orquesta el negocio (errores, imágenes, paginación). Lanza `NotFoundError`; nunca devuelve `None` para "no encontrado".
- **Entidades:** prefijo `pf_*` y columnas `id_<tabla>`; las tablas de auth (`users`, `user_roles`, `user_status`, `auth_providers`, `user_identities`, `user_sessions`) viven aparte, en `postgre_auth.sql`.
- **API:** los routers se montan bajo `/api`; los estáticos, bajo `/static`.
- **Auth:** `routes → service → repository`, con `google_service`, `github_service` y `apple_service` validando tokens. Toda la API exige `X-API-Key` a nivel de router; solo `/health` y `/docs` quedan fuera.
- **Errores:** RFC 9457 (`fastapi-problem` + `rfc9457`) para respuestas uniformes.

## Decisiones

| Estado | Decisión | Motivo |
|---|---|---|
| Aceptado | Arquitectura por feature con `routes`, `service` y `repository`. | Aísla HTTP, negocio y persistencia. |
| Aceptado | El repository es la única capa que hace commit; las relaciones M:N de `project` se resuelven en un único commit. | Evita commits parciales y dependencias cruzadas entre features. |
| Aceptado | Errores de dominio con RFC 9457. | Respuestas uniformes y cliente predecible. |
| Aceptado | Imágenes en Cloudinary; la BD guarda solo la URL. | Evita binarios en la base y simplifica el borrado idempotente. |
| Aceptado | Auth con Google OAuth + JWT: access 15 min, refresh rotativo 1 día, revocación y detección de reuso en `user_sessions`. Roles `admin` y `user`. | Refresh rotativo limita el uso de un token robado. |
| Aceptado | `google_service` valida `aud` y `email_verified`; acepta `id_token` o `access_token` opaco. | Token de otra app no crea sesión. |
| Aceptado | `pf_projects.sort INTEGER NOT NULL DEFAULT 0`; listado público ordena por `sort DESC, name ASC`. | Control manual del orden del HOME sin re-insertar. |
| Aceptado | `github_service` verifica access_token contra GitHub API. `apple_service` verifica identity token JWT contra Apple JWKS. 6 tests. GitHub activo, Apple inactivo ($99/año). | Sigue el patrón de google_service. |
| Aceptado | Todos los recursos: solo `GET /` es público (`verify_api_key`); `GET /pagination`, `GET /{id}` y toda escritura exigen `require_admin`, salvo `GET /project/{id}` (detalle público). | HOME consume `GET /` de project y `GET /detail` de url-grp. |
| Aceptado | El rol `admin` se asigna manualmente en la BD; los usuarios nuevos reciben `user` por defecto. | Sin hacks de asignación automática. |
| Aceptado | Tests con `pytest`; los casos `@pytest.mark.live` se excluyen por defecto. | Los tests base no dependen de servicios externos reales. |
| Aceptado | Contrato de auth alineado: la API devuelve `{access_token, ...}` y el BFF (cookies HttpOnly) consume `access_token`. `/auth/me` devuelve `UserProfile`. | El BFF gestiona la sesión. |
| Aceptado | Nombres duplicados responden 409 (`DuplicateNameError` extiende `ConflictProblem`). | Un duplicado es conflicto de estado, no un request inválido. |
| Aceptado | Logins fallidos se auditan en el log como `event=login_failed` (proveedor, motivo, email; sin secretos). | Sin cambios de BD; Vercel captura stdout. |
| Aceptado | `pf_project_status` como catálogo y `pf_pro_related` N:N simétrica normalizada; `GET /project/statuses` y detalle con relacionados. | El combo sale de la API y el detalle enlaza front/back. |

## Estado

- API activa con los routers `language`, `technology`, `project`, `url`, `url-grp` y `auth` montados bajo `/api`.
- 107 tests: 106 pasan; 1 fallo preexistente (Apple inactivo por costos).

## Pendientes

- Ninguno de funcionalidad. GitHub y Apple implementados (Apple inactivo por costos).

## Deuda técnica

- `live` depende de servicios externos reales; no se ejecuta en la suite por defecto.
