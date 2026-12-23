# 【抜粋】ガチャ演出の分岐。1等（diamond判定）のときはランダムで2通りの演出のどちらかへ進み、慣れていてもドキドキ感が残るようにしている。
# 元ファイル: data/syateki/function/fukubiki/main.mcfunction

execute as @e[type=minecraft:interaction,tag=fukubiki_interaction] at @s on attacker run function syateki:fukubiki/roll
execute as @e[type=minecraft:interaction,tag=fukubiki_interaction,nbt={attack:{}}] at @s run data remove entity @s attack

scoreboard players add @a[tag=fukubiki_roll] fukubiki_tick 1

execute as @a[tag=tokutou] at @s run function syateki:fukubiki/season4/white_fox_fes

execute as @a[tag=fukubiki_roll] if score @s fukubiki_tick matches 1 store result score @s random run random value 1..2
execute as @a[tag=fukubiki_roll] at @s if items block -251 -60 -16 container.13 diamond[custom_data={"fukubiki":1}] if score @s random matches 1 run function syateki:fukubiki/effect_2
execute as @a[tag=fukubiki_roll] at @s if items block -251 -60 -16 container.13 diamond[custom_data={"fukubiki":1}] if score @s random matches 1 run return 0
execute as @a[tag=fukubiki_roll] at @s run function syateki:fukubiki/effect

