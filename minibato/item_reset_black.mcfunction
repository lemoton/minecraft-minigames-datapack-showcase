# 【抜粋】チェスト更新（レア〜レジェンド）。ワールド内にアイテム入りのテンプレートチェストを並べて置き、ランダム値で抽選して、選ばれたチェストを複製（clone）して配置する。座標はそのテンプレート置き場を指している。アイテムが取れなくても次のチャンスが生まれる。
# 元ファイル: data/minibatorowa/function/item_reset_black.mcfunction

#レア～レジェンド
execute store result score @s random run random value 1..31
execute if score @s random matches 10 run clone 237 -60 -28 239 -60 -26 ~-1 ~ ~-1
execute if score @s random matches 11 run clone 237 -60 -52 239 -60 -50 ~-1 ~ ~-1
execute if score @s random matches 12 run clone 237 -60 -48 239 -60 -46 ~-1 ~ ~-1
execute if score @s random matches 13 run clone 237 -60 -44 239 -60 -42 ~-1 ~ ~-1
execute if score @s random matches 14 run clone 237 -60 -40 239 -60 -38 ~-1 ~ ~-1
execute if score @s random matches 15 run clone 237 -60 -36 239 -60 -34 ~-1 ~ ~-1
execute if score @s random matches 16 run clone 237 -60 -32 239 -60 -30 ~-1 ~ ~-1

execute if score @s random matches 1 run clone 233 -60 -52 235 -60 -50 ~-1 ~ ~-1
execute if score @s random matches 2 run clone 233 -60 -48 235 -60 -46 ~-1 ~ ~-1
execute if score @s random matches 3 run clone 233 -60 -44 235 -60 -42 ~-1 ~ ~-1
execute if score @s random matches 4 run clone 233 -60 -40 235 -60 -38 ~-1 ~ ~-1
execute if score @s random matches 5 run clone 233 -60 -36 235 -60 -34 ~-1 ~ ~-1
execute if score @s random matches 6 run clone 233 -60 -32 235 -60 -30 ~-1 ~ ~-1

execute if score @s random matches 7 run clone 229 -60 -52 231 -60 -50 ~-1 ~ ~-1
execute if score @s random matches 8 run clone 229 -60 -48 231 -60 -46 ~-1 ~ ~-1
execute if score @s random matches 9 run clone 229 -60 -44 231 -60 -42 ~-1 ~ ~-1

execute if score @s random matches 17 run clone 237 -60 -24 239 -60 -22 ~-1 ~ ~-1
execute if score @s random matches 18 run clone 237 -60 -20 239 -60 -18 ~-1 ~ ~-1
execute if score @s random matches 19 run clone 237 -60 -16 239 -60 -14 ~-1 ~ ~-1

execute if score @s random matches 20 run clone 233 -60 -28 235 -60 -26 ~-1 ~ ~-1

execute if score @s random matches 21 run clone 229 -60 -40 231 -60 -38 ~-1 ~ ~-1

execute if score @s random matches 22 run clone 237 -60 -12 239 -60 -10 ~-1 ~ ~-1

execute if score @s random matches 23 run clone 233 -60 -24 235 -60 -22 ~-1 ~ ~-1
execute if score @s random matches 24 run clone 233 -60 -20 235 -60 -18 ~-1 ~ ~-1

execute if score @s random matches 25 run clone 237 -60 -8 239 -60 -6 ~-1 ~ ~-1
execute if score @s random matches 26 run clone 237 -60 -4 239 -60 -2 ~-1 ~ ~-1

execute if score @s random matches 27 run clone 233 -60 -16 235 -60 -14 ~-1 ~ ~-1
execute if score @s random matches 28 run clone 233 -60 -12 235 -60 -10 ~-1 ~ ~-1
execute if score @s random matches 29 run clone 233 -60 -8 235 -60 -6 ~-1 ~ ~-1

execute if score @s random matches 30 run clone 229 -60 -36 231 -60 -34 ~-1 ~ ~-1

execute if score @s random matches 31 run clone 233 -60 -4 235 -60 -2 ~-1 ~ ~-1

scoreboard players reset @s random
kill @s
