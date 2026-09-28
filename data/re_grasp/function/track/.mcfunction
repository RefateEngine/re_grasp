# 実行者のアイテムの状態を追跡する

scoreboard players operation @s re_grasp_rmbExit = @s re_grasp_rmbOn
scoreboard players operation @s re_grasp_rmbOn = @s re_grasp_rmbRaw
execute store success score @s re_grasp_rmbEnter if score @s re_grasp_rmbOn matches 1 unless score @s re_grasp_rmbExit matches 1
execute store success score @s re_grasp_rmbExit if score @s re_grasp_rmbExit matches 1 unless score @s re_grasp_rmbOn matches 1

scoreboard players operation @s re_grasp_lmbOn = @s re_grasp_lmbRaw


scoreboard players set @s re_grasp_rmbRaw 0
scoreboard players set @s re_grasp_lmbRaw 0

