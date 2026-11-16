#> re_grasp:track/
# 実行者(プレイヤー)のクリック入力をスコアに反映する
# 毎tick実行する必要があります
#
# 入力は進捗・エンチャントが raw に溜めたものを読むので、実際のクリックより1tick遅れる

# 右クリック
#   1. exit に前のtickの on を退避する
#   2. on を溜まっていた入力で更新する
#   3. enter = 今押していて、前は押していなかった
#   4. exit  = 前は押していて、今は押していない
scoreboard players operation @s re_grasp.rmb.exit = @s re_grasp.rmb.on
scoreboard players operation @s re_grasp.rmb.on = @s re_grasp.rmb.raw
execute store success score @s re_grasp.rmb.enter if score @s re_grasp.rmb.on > @s re_grasp.rmb.exit
execute store success score @s re_grasp.rmb.exit if score @s re_grasp.rmb.exit > @s re_grasp.rmb.on

# 左クリック (押した瞬間しか検知できない)
scoreboard players operation @s re_grasp.lmb.enter = @s re_grasp.lmb.raw

# 次のtickの入力を溜め直す
scoreboard players set @s re_grasp.rmb.raw 0
scoreboard players set @s re_grasp.lmb.raw 0
