#> re_grasp:load

# 右クリック
scoreboard objectives add re_grasp.rmb.enter dummy
scoreboard objectives add re_grasp.rmb.on dummy
scoreboard objectives add re_grasp.rmb.exit dummy

# 左クリック
scoreboard objectives add re_grasp.lmb.enter dummy

# 内部用: 進捗・エンチャントが検知した入力を、次の re_grasp:track/ まで溜めておく
scoreboard objectives add re_grasp.rmb.raw dummy
scoreboard objectives add re_grasp.lmb.raw dummy
