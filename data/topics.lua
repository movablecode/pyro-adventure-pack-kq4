-- packs/kq4/data/topics.lua (sierra topic_popup 모드용)
return {
  {
    id = "t_cupid_greet",
    npc = "cupid",
    label = "L_topic_cupid_talk",
    cond = nil,
    lines = { "L_003_031", "L_003_016" },
    on_end = { { action = "set_flag", flag = "talked_cupid", value = true } },
  },
  {
    id = "t_ogress_greet",
    npc = "ogress",
    label = "L_topic_ogress_talk",
    cond = nil,
    lines = { "L_004_010", "L_004_011" },
    on_end = { { action = "set_flag", flag = "saw_ogress", value = true } },
  },
}
