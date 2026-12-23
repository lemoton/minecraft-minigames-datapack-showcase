# 【抜粋】射的のポイント計算。的の下の羊毛の色でポイント倍率が変わり、命中時は音とパーティクルで伝え、プレイヤーごとにポイントを加算する。シーズン用の魔女は、床の色を一段階上げて倍率を変える。
# 元ファイル: data/syateki/function/point_get.mcfunction

#ポイント倍率
execute as @e[tag=point,tag=!witch] at @s unless entity @s[nbt={Health:20.0f}] if block ~ ~-1 ~ orange_wool run scoreboard players operation @s syateki_point *= $orange syateki_point
execute as @e[tag=point,tag=!witch] at @s unless entity @s[nbt={Health:20.0f}] if block ~ ~-1 ~ red_wool run scoreboard players operation @s syateki_point *= $red syateki_point
execute as @e[tag=point,tag=!witch] at @s unless entity @s[nbt={Health:20.0f}] if block ~ ~-1 ~ purple_wool run scoreboard players operation @s syateki_point *= $purple syateki_point

execute as @e[tag=point,tag=!pig,tag=!witch,scores={syateki_id=1}] at @p[scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run playsound block.note_block.bell master @p[scores={syateki_id=1}] ~ ~ ~ 1 1
execute as @e[tag=point,tag=pig,scores={syateki_id=1}] at @p[scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run playsound entity.pig.ambient master @p[scores={syateki_id=1}] ~ ~ ~ 1 1

execute as @e[tag=point,tag=!witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run particle happy_villager ~ ~ ~ 0.5 1 0.5 0 50 force @a
execute as @e[tag=point,tag=!witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run particle end_rod ~ ~ ~ 0.5 1 0.5 0 50 force @a

execute as @e[tag=point,tag=!witch,scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run scoreboard players operation @p[scores={syateki_id=1}] syateki_point += @s syateki_point

execute as @e[tag=point,tag=!witch,scores={syateki_id=1},type=pig] unless entity @s[nbt={Health:20.0f}] as @a[scores={syateki_id=1}] run scoreboard players add @s syateki_pig 1
execute as @e[tag=point,tag=!witch,scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run kill @s


execute as @e[tag=point,tag=!pig,tag=!witch,scores={syateki_id=2}] at @p[scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run playsound block.note_block.bell master @p[scores={syateki_id=2}] ~ ~ ~ 1 1
execute as @e[tag=point,tag=pig,scores={syateki_id=2}] at @p[scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run playsound entity.pig.ambient master @p[scores={syateki_id=2}] ~ ~ ~ 1 1

execute as @e[tag=point,tag=!witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run particle happy_villager ~ ~ ~ 0.5 1 0.5 0 50 force @a
execute as @e[tag=point,tag=!witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run particle end_rod ~ ~ ~ 0.5 1 0.5 0 50 force @a

execute as @e[tag=point,tag=!witch,scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run scoreboard players operation @p[scores={syateki_id=2}] syateki_point += @s syateki_point


execute as @e[tag=point,scores={syateki_id=2},type=pig] unless entity @s[nbt={Health:20.0f}] as @a[scores={syateki_id=2}] run scoreboard players add @s syateki_pig 1
execute as @e[tag=point,tag=!witch,scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run kill @s


execute as @e[tag=point,tag=!pig,tag=!witch,scores={syateki_id=3}] at @p[scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run playsound block.note_block.bell master @p[scores={syateki_id=3}] ~ ~ ~ 1 1
execute as @e[tag=point,tag=pig,scores={syateki_id=3}] at @p[scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run playsound entity.pig.ambient master @p[scores={syateki_id=3}] ~ ~ ~ 1 1

execute as @e[tag=point,tag=!witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run particle happy_villager ~ ~ ~ 0.5 1 0.5 0 50 force @a
execute as @e[tag=point,tag=!witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run particle end_rod ~ ~ ~ 0.5 1 0.5 0 50 force @a

execute as @e[tag=point,tag=!witch,scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run scoreboard players operation @p[scores={syateki_id=3}] syateki_point += @s syateki_point


execute as @e[tag=point,scores={syateki_id=3},type=pig] unless entity @s[nbt={Health:20.0f}] as @a[scores={syateki_id=3}] run scoreboard players add @s syateki_pig 1
execute as @e[tag=point,tag=!witch,scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run kill @s

#シーズン用
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] at @p[scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run playsound entity.witch.ambient master @p[scores={syateki_id=1}] ~ ~ ~ 0.15 1
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run particle cloud ~ ~-1 24.0 3 3 7 0 250 force @a
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 30 ~3 -61 17 purple_wool replace red_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 30 ~3 -61 17 red_wool replace orange_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 30 ~3 -61 17 orange_wool replace yellow_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=1}] unless entity @s[nbt={Health:20.0f}] run kill @s

execute as @e[tag=point,tag=witch,scores={syateki_id=2}] at @p[scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run playsound entity.witch.ambient master @p[scores={syateki_id=1}] ~ ~ ~ 0.15 1
execute as @e[tag=point,tag=witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run particle cloud ~ ~-1 24.0 3 3 7 0 250 force @a
execute as @e[tag=point,tag=witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 12 ~3 -61 -1 purple_wool replace red_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 12 ~3 -61 -1 red_wool replace orange_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=2}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 12 ~3 -61 -1 orange_wool replace yellow_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=2}] unless entity @s[nbt={Health:20.0f}] run kill @s

execute as @e[tag=point,tag=witch,scores={syateki_id=3}] at @p[scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run playsound entity.witch.ambient master @p[scores={syateki_id=1}] ~ ~ ~ 0.15 1
execute as @e[tag=point,tag=witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run particle cloud ~ ~-1 24.0 3 3 7 0 250 force @a
execute as @e[tag=point,tag=witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 -5 ~3 -61 -18 purple_wool replace red_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 -5 ~3 -61 -18 red_wool replace orange_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=3}] at @s unless entity @s[nbt={Health:20.0f}] run fill ~-3 -61 -5 ~3 -61 -18 orange_wool replace yellow_wool
execute as @e[tag=point,tag=witch,scores={syateki_id=3}] unless entity @s[nbt={Health:20.0f}] run kill @s