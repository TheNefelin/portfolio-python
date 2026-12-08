from sqlalchemy.ext.asyncio import AsyncSession

from src.core import image as image_service
from src.core.exceptions import DuplicateNameError, NotFoundError
from src.models import Project, ProjectStatus
from src.schemas import dtos

from . import repository

PATH = "project"


async def get_all(db: AsyncSession, page: int = 1, limit: int = 20, search: str = "") -> dtos.PaginationResponse[dtos.ProjectResponse]:
  total = await repository.count(db, search)
  entities = await repository.get_all(db, page, limit, search)
  items = [dtos.ProjectResponse.model_validate(e) for e in entities]
  return dtos.PaginationResponse(page=page, limit=limit, total=total, items=items)


async def get_statuses(db: AsyncSession) -> list[dtos.ProjectStatusResponse]:
  return [dtos.ProjectStatusResponse.model_validate(s) for s in await repository.get_all_statuses(db)]


async def get_by_id(db: AsyncSession, id: int) -> dtos.ProjectDetailResponse:
  entity = await repository.get_by_id(db, id)
  if not entity:
    raise NotFoundError("Project")

  related = await repository.get_related(db, id)
  return dtos.ProjectDetailResponse.model_validate(entity).model_copy(
    update={"related": [dtos.ProjectRelatedResponse.model_validate(p) for p in related]}
  )


async def _validate_refs(db: AsyncSession, data: dtos.ProjectRequest) -> None:
  if data.project_status_id is not None and await db.get(ProjectStatus, data.project_status_id) is None:
    raise NotFoundError("Project status")

  for related_id in data.related_ids or []:
    if await db.get(Project, related_id) is None:
      raise NotFoundError("Related project")


async def create(db: AsyncSession, data: dtos.ProjectRequest) -> dtos.ProjectResponse:
  if await repository.exists_by_name(db, data.name):
    raise DuplicateNameError(data.name)
  await _validate_refs(db, data)

  dump = data.model_dump(exclude={"language_ids", "technology_ids", "related_ids"})
  dump["project_status_id"] = data.project_status_id or 1
  entity = await repository.create(db, dump, data.language_ids, data.technology_ids, data.related_ids or [])
  return dtos.ProjectResponse.model_validate(entity)


async def update(db: AsyncSession, id: int, data: dtos.ProjectRequest) -> dtos.ProjectResponse:
  entity = await repository.get_by_id(db, id)
  if not entity:
    raise NotFoundError("Project")
  if await repository.exists_by_name(db, data.name, exclude_id=id):
    raise DuplicateNameError(data.name)
  await _validate_refs(db, data)

  dump = data.model_dump(exclude_unset=True, exclude={"language_ids", "technology_ids", "related_ids"})
  if dump.get("project_status_id") is None:
    dump.pop("project_status_id", None)
  entity = await repository.update(db, entity, dump, data.language_ids, data.technology_ids, data.related_ids)
  return dtos.ProjectResponse.model_validate(entity)


async def delete(db: AsyncSession, id: int) -> None:
  entity = await repository.get_by_id(db, id)
  if not entity:
    raise NotFoundError("Project")
  if entity.img_url:
    image_service.delete_image_by_url(entity.img_url)
  await repository.delete(db, entity)


async def upload_image(db: AsyncSession, id: int, file_bytes: bytes) -> dtos.ProjectResponse:
  entity = await repository.get_by_id(db, id)
  if not entity:
    raise NotFoundError("Project")
  if entity.img_url:
    image_service.delete_image_by_url(entity.img_url)
  url = image_service.upload_image_16_9(PATH, file_bytes)
  entity = await repository.set_image_url(db, id, url)
  return dtos.ProjectResponse.model_validate(entity)


async def delete_image(db: AsyncSession, id: int) -> None:
  entity = await repository.get_by_id(db, id)
  if not entity:
    raise NotFoundError("Project")
  if entity.img_url:
    image_service.delete_image_by_url(entity.img_url)
  await repository.set_image_url(db, id, None)