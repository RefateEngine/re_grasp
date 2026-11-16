#> re_grasp:uninstall

scoreboard objectives remove re_grasp.rmb.enter
scoreboard objectives remove re_grasp.rmb.on
scoreboard objectives remove re_grasp.rmb.exit
scoreboard objectives remove re_grasp.lmb.enter
scoreboard objectives remove re_grasp.rmb.raw
scoreboard objectives remove re_grasp.lmb.raw

# RDSG対応前のバージョンが作成したもの
scoreboard objectives remove re_grasp_rmbEnter
scoreboard objectives remove re_grasp_rmbOn
scoreboard objectives remove re_grasp_rmbExit
scoreboard objectives remove re_grasp_rmbRaw
scoreboard objectives remove re_grasp_lmbEnter
scoreboard objectives remove re_grasp_lmbRaw
data remove storage re_grasp: _

tellraw @a "re_grasp was successfully uninstalled."
