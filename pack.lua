-- packs/kq4/pack.lua — King's Quest IV 증명 팩 (pyro-adventure A3)
return {
  id = "kq4",
  title = "L_ui_title",
  version = "0.1.0",
  profile = "sierra",
  resolution = { w = 1280, h = 720 },
  modules = {
    schedule = false,
    deduction = false,
    endings = false,
    grades = false,
    journal = false,
  },
  start_room = "beach_meadow",
  start_clock = { day = 1, hour = 10, minute = 0 },
  data = {
    rooms = "data.rooms",
    exits = "data.exits",
    hotspots = "data.hotspots",
    items = "data.items",
    topics = "data.topics",
    dialogue_trees = "data.dialogue_trees",
    scenes = "data.scenes",
  },
  lines = "text.ko.lines",
  hooks = nil,
  assets = "assets/",
}
