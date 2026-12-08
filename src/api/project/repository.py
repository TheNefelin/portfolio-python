from sqlalchemy import delete as sql_delete, func, or_, select
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import joinedload

from src.models.models import Language, Project, ProjectRelated, ProjectStatus, Technology


def _relations_options():
  # load_only exige listar cada columna que el DTO serializa; si falta una,
  # Pydantic dispara lazy IO fuera del greenlet (MissingGreenlet).
  return [
    joinedload(Project.project_status),
    joinedload(Project.languages).load_only(
      Language.id_language, Language.name, Language.img_url, Language.is_enabled,
      Language.created_at, Language.updated_at,
    ),
    joinedload(Project.technologies).load_only(
      Technology.id_technology, Technology.name, Technology.img_url, Technology.is_enabled,
      Technology.created_at, Technology.updated_at,
    ),
  ]


async def _resolve_languages(db: AsyncSession, ids: list[int]) -> list[Language]:
  if not ids:
    return []
  result = await db.execute(select(Language).where(Language.id_language.in_(ids)))
  return list(result.scalars().all())


async def _resolve_technologies(db: AsyncSession, ids: list[int]) -> list[Technology]:
  if not ids:
    return []
  result = await db.execute(select(Technology).where(Technology.id_technology.in_(ids)))
  return list(result.scalars().all())


async def count(db: AsyncSession, search: str = "") -> int:
  stmt = select(func.count(Project.id_project))
  if search:
    stmt = stmt.where(Project.name.ilike(f"%{search}%"))
  result = await db.execute(stmt)
  return result.scalar_one()


async def get_all(db: AsyncSession, page: int = 1, limit: int = 20, search: str = "") -> list[Project]:
  offset = (page - 1) * limit
  stmt = select(Project).options(*_relations_options()).order_by(Project.sort.desc(), Project.name.asc()).offset(offset).limit(limit)
  if search:
    stmt = stmt.where(Project.name.ilike(f"%{search}%"))
  result = await db.execute(stmt)
  return list(result.unique().scalars().all())


async def get_by_id(db: AsyncSession, id: int) -> Project | None:
  stmt = select(Project).options(*_relations_options()).where(Project.id_project == id)
  result = await db.execute(stmt)
  return result.unique().scalar_one_or_none()


async def exists_by_name(db: AsyncSession, name: str, exclude_id: int | None = None) -> bool:
  stmt = select(Project).where(Project.name.ilike(name.strip()))
  if exclude_id is not None:
    stmt = stmt.where(Project.id_project != exclude_id)
  result = await db.execute(stmt)
  return result.scalar_one_or_none() is not None


async def get_all_statuses(db: AsyncSession) -> list[ProjectStatus]:
  result = await db.execute(select(ProjectStatus).order_by(ProjectStatus.name.asc()))
  return list(result.scalars().all())


async def get_related(db: AsyncSession, id_project: int) -> list[Project]:
  """Proyectos relacionados en cualquier dirección (la relación es simétrica)."""
  pairs = (await db.execute(
    select(ProjectRelated).where(
      or_(ProjectRelated.id_project == id_project, ProjectRelated.id_related == id_project)
    )
  )).scalars().all()

  related_ids = [p.id_related if p.id_project == id_project else p.id_project for p in pairs]
  if not related_ids:
    return []

  result = await db.execute(
    select(Project).where(Project.id_project.in_(related_ids)).order_by(Project.name.asc())
  )
  return list(result.scalars().all())


async def set_related(db: AsyncSession, id_project: int, related_ids: list[int]) -> None:
  """Reemplaza las relaciones del proyecto guardando cada par normalizado."""
  await db.execute(
    sql_delete(ProjectRelated).where(
      or_(ProjectRelated.id_project == id_project, ProjectRelated.id_related == id_project)
    )
  )

  pairs = {(min(id_project, rid), max(id_project, rid)) for rid in related_ids if rid != id_project}
  db.add_all([ProjectRelated(id_project=a, id_related=b) for a, b in sorted(pairs)])


async def create(db: AsyncSession, data: dict, language_ids: list[int], technology_ids: list[int], related_ids: list[int] | None = None) -> Project:
  entity = Project(**data)
  entity.languages = await _resolve_languages(db, language_ids)
  entity.technologies = await _resolve_technologies(db, technology_ids)
  db.add(entity)
  await db.flush()
  project_id = entity.id_project
  if related_ids is not None:
    await set_related(db, project_id, related_ids)
  await db.commit()
  return await get_by_id(db, project_id)


async def update(db: AsyncSession, entity: Project, data: dict, language_ids: list[int], technology_ids: list[int], related_ids: list[int] | None = None) -> Project:
  for key, value in data.items():
    setattr(entity, key, value)
  entity.languages = await _resolve_languages(db, language_ids)
  entity.technologies = await _resolve_technologies(db, technology_ids)
  project_id = entity.id_project
  if related_ids is not None:
    await set_related(db, project_id, related_ids)
  await db.commit()
  return await get_by_id(db, project_id)


async def set_image_url(db: AsyncSession, id: int, url: str | None) -> Project:
  entity = await get_by_id(db, id)
  if not entity:
    return entity
  entity.img_url = url
  await db.commit()
  return await get_by_id(db, id)


async def delete(db: AsyncSession, entity: Project) -> None:
  await db.delete(entity)
  await db.commit()