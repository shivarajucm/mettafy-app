from typing import Literal

from pydantic import BaseModel, Field


class CheckoutIn(BaseModel):
    plan: Literal["monthly", "yearly"]


class VerifyIn(BaseModel):
    order_id: str = Field(max_length=60)
    payment_id: str = Field(max_length=60)
    signature: str = Field(max_length=200)


class DemoIn(BaseModel):
    outcome: Literal["success", "pending", "failed"] = "success"


class SettingsIn(BaseModel):
    """Prices in whole rupees; rates as fractions (0.2 = 20%)."""

    monthly_inr: int | None = Field(default=None, ge=1, le=100_000)
    yearly_inr: int | None = Field(default=None, ge=1, le=1_000_000)
    monthly_active: bool | None = None
    yearly_active: bool | None = None
    platform_fee_rate: float | None = Field(default=None, ge=0, le=0.5)
    pro_discount_rate: float | None = Field(default=None, ge=0, le=0.5)


class JobsRunIn(BaseModel):
    dry_run: bool = False
