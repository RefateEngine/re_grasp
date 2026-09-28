execute if score @s re_grasp_rmbEnter matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" ENTER","color":"aqua"}]
execute if score @s re_grasp_rmbOn matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" ON","color":"yellow"}]
execute if score @s re_grasp_rmbExit matches 1 run tellraw @s [{"text":"RMB","color":"gold"},{"text":" EXIT","color":"red"}]

execute if score @s re_grasp_lmbEnter matches 1 run tellraw @s [{"text":"LMB","color":"gold"},{"text":" ENTER","color":"aqua"}]
