# adventure-pack-kq4

King's Quest IV proof pack for [`pyro-adventure`](https://github.com/movablecode/pyro-adventure) (`>=0.2.0`).

- **Plugin name:** `adventure-pack-kq4`
- **Version:** `0.1.0`
- **Requires:** `pyro >= 0.8.11`, `adventure >= 0.2.0`
- **Profile:** `sierra`

## Contents
- `pyro-plugin.moon` — plugin manifest (declares `dependencies.adventure = ">=0.2.0"`)
- `init.lua` — minimal shell returning `pack.lua`
- `pack.lua` — pack metadata & module mapping
- `data/` — rooms, exits, hotspots, items, topics, dialogue trees, scenes
- `text/ko/lines.lua` — extracted Korean lines
- `assets/` — baked 1280×720 WebP assets

## Verification
```bash
luajit tests/test_pack.lua
```
