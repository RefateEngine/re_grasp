execute if score @s re_grasp.rmb.enter matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" ENTER","color":"aqua"}]
execute if score @s re_grasp.rmb.on matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" ON","color":"yellow"}]
execute if score @s re_grasp.rmb.exit matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" EXIT","color":"red"}]

execute if score @s re_grasp.lmb.enter matches 1 run tellraw @s [{"text":"LMB","color":"gold"},{"text":" ENTER","color":"aqua"}]
