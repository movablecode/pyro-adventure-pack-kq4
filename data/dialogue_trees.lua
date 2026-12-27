-- packs/kq4/data/dialogue_trees.lua (2 대화 트리)
return {
  cupid_1 = {
    id = "cupid_1",
    npc = "cupid",
    prompt = "L_003_022",
    choices = {
      { label = "L_topic_cupid_talk", goto = "end", on_pick = { { action = "say", line = "L_003_031" } } },
      { label = "L_hs_bow_name", goto = "end", on_pick = { { action = "say", line = "L_003_016" } } },
    },
  },
  ogress_1 = {
    id = "ogress_1",
    npc = "ogress",
    prompt = "L_004_006",
    choices = {
      { label = "L_topic_ogress_talk", goto = "end", on_pick = { { action = "say", line = "L_004_010" } } },
      { label = "L_hs_door_name", goto = "end", on_pick = { { action = "say", line = "L_004_011" } } },
    },
  },
}
