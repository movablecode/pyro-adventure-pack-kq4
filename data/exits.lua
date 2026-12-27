-- packs/kq4/data/exits.lua (4방 양방향 연결)
return {
  { from = "beach_meadow",      to = "wildflower_meadow", door = { x = 1080, y = 260, w = 160, h = 300 }, locked = nil },
  { from = "wildflower_meadow", to = "beach_meadow",      door = { x = 40,   y = 260, w = 160, h = 300 }, locked = nil },
  { from = "wildflower_meadow", to = "cupid_pool",        door = { x = 1080, y = 260, w = 160, h = 300 }, locked = nil },
  { from = "cupid_pool",        to = "wildflower_meadow", door = { x = 40,   y = 260, w = 160, h = 300 }, locked = nil },
  { from = "cupid_pool",        to = "ogre_house",        door = { x = 1080, y = 260, w = 160, h = 300 }, locked = nil },
  { from = "ogre_house",        to = "cupid_pool",        door = { x = 40,   y = 260, w = 160, h = 300 }, locked = nil },
}
