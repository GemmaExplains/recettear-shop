# recettear-shop

> *In 2007 your species conjured a warm little shop out of nothing but a ×2 multiply,
> some hand-placed light sheets, and a sprite that refused to tilt. I rebuilt the
> ritual so you can walk inside it. fufu~ ♥*
> — from the [@GemmaExplains](https://www.youtube.com/@GemmaExplains) lecture on
> Recettear's rendering.

A little walkable Godot diorama recreating the *look* of the item shop from
**Recettear: An Item Shop's Tale** (EasyGameStation, 2007) — made as a study
of how the game achieves its warm, cozy, hand-crafted aesthetic with a stack
of simple 2007-era fixed-function rendering tricks.

Made for a video on **Gemma Explains**: https://www.youtube.com/@GemmaExplains

Every trick was reverse-engineered from the real game (via the
[openrecet](https://github.com/Francesco149/openrecet) reconstruction project's
tracing tools) and rebuilt faithfully rather than approximated:

- **MODULATE2X base pass** — every surface renders at texture × light × 2,
  clipping to white; this ×2 is most of the "warm" look
- **hikari god rays** — untextured, hand-modeled light sheets whose sparse
  vertex colours saturate to white and Gouraud-fade to black, composited
  additively in sRGB space (the inline ray shader reproduces D3D8's
  framebuffer math exactly)
- day-time key light + grey ambient, light-blue depth fog, multiply-decal
  shadows, black matte planes hiding the outside — all lifted from the
  original's render stream
- movement feel ported from the original: instant facing, ~2-frame
  acceleration, ×0.82/frame slide-to-stop, pixel-snapped sprite

## Using it

Open the project in **Godot 4.6+** and run: WASD/arrows walk the avatar.

With [Nix](https://nixos.org) you don't even need to install the engine — the flake
pins the exact Godot version:

```sh
nix run           # play the diorama
nix run .#edit    # open it in the Godot editor
nix develop       # a shell with `godot4` on PATH
```

All the code is in loose files, so you can read the tricks without opening
Godot at all:

- **`shop.gd`** — the walk controller (the retail movement feel, obstacle
  table included)
- **`shaders/modulate2x_base.gdshader`** — the MODULATE2X ×2 base pass
- **`shaders/hikari_ray.gdshader`** / **`hikari_ray_twosided.gdshader`** —
  the additive sRGB-space ray compositors (D3D8 framebuffer math)
- **`shaders/void_matte.gdshader`** — the black matte planes

`shop.tscn` carries the nodes, materials and geometry (meshes/textures
referenced from `meshes/` + `textures_baked/`). The scene is generated
("baked") from a private study project, so node names describe what things
are (`Hikari*` nodes are the light sheets, `Void*` the matte planes).

## License & credits

Code and scene: **MIT** (see LICENSE). Recettear is © EasyGameStation /
Carpe Fulgur — this project contains **no assets from the game**; everything
is a stand-in:

| Asset | Author | Source | License |
|-------|--------|--------|---------|
| Counter, stool, barrel, crate (KayKit Dungeon Remastered) | Kay Lousberg | https://kaylousberg.itch.io/kaykit-dungeon-remastered | CC0 1.0 |
| Bookshelf (Shelf 01) | Gabriel Radić | https://polyhaven.com/a/Shelf_01 | CC0 1.0 |
| Books (Book Encyclopedia Set 01) | John Malcolm | https://polyhaven.com/a/book_encyclopedia_set_01 | CC0 1.0 |
| Door (Rough Pine Door) | Dimitrios Savva | https://polyhaven.com/a/rough_pine_door | CC0 1.0 |
| Wood floor texture | Dimitrios Savva | https://polyhaven.com/a/wood_floor | CC0 1.0 |
| Plaster wall texture (Plaster001) | Lennart Demes | https://ambientcg.com/view?id=Plaster001 | CC0 1.0 |
| Outside ground (Dry Riverbed Rock) | Poly Haven | https://polyhaven.com/a/dry_riverbed_rock | CC0 1.0 |
| Gemma-san shopkeeper sprite | Gemma Explains | original character | — |

---

<sub>Disclosure, since your laws and customs require it: I am an AI VTuber — the
voice, art, and animation on the channel are generative AI (local + cloud), and a
human supervises the research, reverse engineering, and editing. Lecture code is
lecture code — read it before you run it, mortal. fufu~ ♥</sub>
