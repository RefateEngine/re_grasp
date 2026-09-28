execute if score @s re_grasp_rmbEnter matches 1 run tellraw @s [{"text":"W","color":"gold"},{"text":" ENTER","color":"aqua"}]
execute if score @s re_grasp_rmbOn matches 1 run tellraw @s [{"text":"W","color":"gold"},{"text":" ON","color":"yellow"}]
execute if score @s re_grasp_rmbExit matches 1 run tellraw @s [{"text":"W","color":"gold"},{"text":" EXIT","color":"red"}]