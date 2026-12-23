# 【抜粋】救援物資チェストの配置。周囲にカーペットを敷いて目立たせ、ワールド内のテンプレート置き場から専用アイテム入りのチェストを複製（clone）して置く。座標はそのテンプレートを指している。
# 元ファイル: data/minibatorowa/function/p_chest.mcfunction

execute as @e[tag=package] at @s run fill ~-1 ~ ~-1 ~1 ~ ~1 lime_carpet replace air
execute as @e[tag=package] at @s if score $chest package matches 1 run clone 246 -60 -43 246 -60 -43 ~ ~ ~
execute as @e[tag=package] at @s if score $chest package matches 2 run clone 246 -60 -39 246 -60 -39 ~ ~ ~
execute as @e[tag=package] at @s if score $chest package matches 3 run clone 246 -60 -35 246 -60 -35 ~ ~ ~
execute as @e[tag=package] at @s if score $chest package matches 4 run clone 246 -60 -31 246 -60 -31 ~ ~ ~
