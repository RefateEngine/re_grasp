#> re_grasp:track/z/raw_right
# @within advancement re_grasp:rmb
# 検知用アイテムを使用している間、毎tick実行される

scoreboard players set @s re_grasp.rmb.raw 1
advancement revoke @s only re_grasp:rmb
