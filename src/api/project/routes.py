from typing import Annotated
from fastapi import APIRouter, Depends, File, UploadFile
from sqlalchemy.ext.asyncio import AsyncSession
from starlette.status import HTTP_200_OK, HTTP_201_CREATED, HTTP_204_NO_CONTENT

from src.core.database import get_db
from src.core.dependencies import verify_api_key
from src.core.security import require_admin
from src.schemas import dtos

from . import service

router = APIRouter(prefix="/project", tags=["project"], dependencies=[Depends(verify_api_key)])


@router.get("/pagination", response_model=dtos.PaginationResponse[dtos.ProjectResponse], status_code=HTTP_200_OK, dependencies=[Depends(require_admin)])
async def get_all_pagination(
  params: Annotated[dtos.PaginationRequest, Depends()],
  db: AsyncSession = Depends(get_db),
):
  return await service.get_all(db, params.page, params.limit, params.search)


@router.get("/", response_model=list[dtos.ProjectResponse], status_code=HTTP_200_OK)
async def get_all(db: AsyncSession = Depends(get_db)):
  result = await service.get_all(db, page=1, limit=100)
  return result.items


@router.get("/statuses", response_model=list[dtos.ProjectStatusResponse], status_code=HTTP_200_OK)
async def get_statuses(db: AsyncSession = Depends(get_db)):
  return await service.get_statuses(db)


@router.get("/{id}", response_model=dtos.ProjectDetailResponse, status_code=HTTP_200_OK)
async def get_by_id(id: int, db: AsyncSession = Depends(get_db)):
  return await service.get_by_id(db, id)


@router.post("/", response_model=dtos.ProjectResponse, status_code=HTTP_201_CREATED, dependencies=[Depends(require_admin)])
async def create(data: dtos.ProjectRequest, db: AsyncSession = Depends(get_db)):
  return await service.create(db, data)


@router.put("/{id}", response_model=dtos.ProjectResponse, status_code=HTTP_200_OK, dependencies=[Depends(require_admin)])
async def update(id: int, data: dtos.ProjectRequest, db: AsyncSession = Depends(get_db)):
  return await service.update(db, id, data)


@router.delete("/{id}", status_code=HTTP_204_NO_CONTENT, dependencies=[Depends(require_admin)])
async def delete(id: int, db: AsyncSession = Depends(get_db)):
  await service.delete(db, id)


@router.post("/{id}/upload-image", response_model=dtos.ProjectResponse, status_code=HTTP_200_OK, dependencies=[Depends(require_admin)])
async def upload_image(id: int, file: UploadFile = File(...), db: AsyncSession = Depends(get_db)):
  return await service.upload_image(db, id, await file.read())


@router.delete("/{id}/image", status_code=HTTP_204_NO_CONTENT, dependencies=[Depends(require_admin)])
async def delete_image(id: int, db: AsyncSession = Depends(get_db)):
  await service.delete_image(db, id)