-- packs/kq4/data/scenes.lua (오프닝 나레이션 씬: PIC 120 + 001-120.txt)
return {
  opening = {
    id = "opening",
    kind = "narration",
    frames = {
      { image = "assets/ill/sc_120.webp", fade = 0.8, hold = 0, effect = "fade" },
    },
    lines = {
      "L_scene_opening_000",
      "L_scene_opening_001",
      "L_scene_opening_002",
      "L_scene_opening_003",
      "L_scene_opening_004",
      "L_scene_opening_005",
      "L_scene_opening_006",
      "L_scene_opening_007",
      "L_scene_opening_008",
    },
    text_style = { size = 22, band = true, align = "center", typewriter = 0 },
    skippable = true,
    on_end = { { action = "goto_room", room = "beach_meadow" } },
  },
}
