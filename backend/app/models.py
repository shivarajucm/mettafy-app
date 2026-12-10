"""Imports every module's `models.py` so their tables register on Base."""

import importlib
import pkgutil

from app import modules

for _m in pkgutil.iter_modules(modules.__path__):
    try:
        importlib.import_module(f"app.modules.{_m.name}.models")
    except ModuleNotFoundError as e:
        if e.name != f"app.modules.{_m.name}.models":
            raise
