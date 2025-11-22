from pydantic import BaseModel, field_validator
from fastapi import HTTPException
from typing import List

class PatientInfo(BaseModel):
    gender: str
    age: int
    symptoms: List[str]

    @field_validator("symptoms")
    def validate_symptoms(cls, v):
        if not isinstance(v, list) or len(v) == 0:
            raise HTTPException(
                status_code=400,
                detail="symptoms must be a non-empty list"
            )
        return v