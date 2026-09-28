# 実行者のアイテムの状態を追跡する

scoreboard players operation @s re_grasp_rmbExit = @s re_grasp_rmbOn
scoreboard players operation @s re_grasp_rmbOn = @s re_grasp_rmbRaw
execute store success score @s re_grasp_rmbEnter if entity @s[scores={re_grasp_rmbOn=1,re_grasp_rmbExit=0}]
execute store success score @s re_grasp_rmbExit if entity @s[scores={re_grasp_rmbExit=1,re_grasp_rmbOn=0}]

# 左クリック長押し検知の実装待ってます
scoreboard players operation @s re_grasp_lmbEnter = @s re_grasp_lmbRaw


scoreboard players set @s re_grasp_rmbRaw 0
scoreboard players set @s re_grasp_lmbRaw 0

