"""Recipe registry.

Every recipe is a function ``name(seed=0, **params) -> RGBA float array`` (final size,
straight alpha, RGB bled). It is registered with ``@recipe(...)`` metadata that the
library builder writes into manifest.json.
"""
from __future__ import annotations

REGISTRY: dict = {}


def recipe(kind, grid=None, axis=None, loop=False, use="", roblox=None, tint=(1.0, 1.0, 1.0), size=None):
    """kind: 'single' | 'flipbook' | 'strip'. grid: (cols, rows). axis: 'u' strip tiling axis
    ('u' = horizontal / along the image width). loop: flipbook loops seamlessly."""

    def deco(fn):
        REGISTRY[fn.__name__] = dict(fn=fn, kind=kind, grid=grid, axis=axis, loop=loop, use=use,
                                     roblox=roblox or {}, tint=tint, size=size, module=fn.__module__)
        return fn

    return deco


def generate(name, seed=0, **params):
    return REGISTRY[name]["fn"](seed=seed, **params)


def load_all():
    import importlib
    for m in MODULES:
        try:
            importlib.import_module(f"{__name__}.{m}")
        except ModuleNotFoundError as e:  # a recipe module that is not written yet
            if e.name != f"{__name__}.{m}":
                raise
    return REGISTRY


MODULES = ["slash", "impact", "rings", "smoke", "fire", "lightning", "debris", "magic", "elements", "trails", "hero_slash", "hero_blast",
           "hero_elem", "inked"]


# Shared Roblox setting presets -------------------------------------------------
def pe(layout=None, mode=None, light=(0.0, 1.0), extra=None):
    d = {"class": "ParticleEmitter", "LightEmission": list(light), "LightInfluence": 0}
    if layout:
        d["FlipbookLayout"] = layout
        d["FlipbookMode"] = mode or "OneShot"
    d.update(extra or {})
    return d


def beam(mode="Wrap", light=(0.5, 1.0), extra=None):
    d = {"class": "Beam/Trail", "TextureMode": mode, "LightEmission": list(light), "LightInfluence": 0,
         "note": "U (image width) runs along the length"}
    d.update(extra or {})
    return d
