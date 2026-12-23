# 【抜粋】ガチャの抽選開始。ポイント不足なら理由と現在ポイントを表示して中断し、足りていれば抽選して演出へ進む。
# 元ファイル: data/syateki/function/fukubiki/roll.mcfunction

execute unless score @s fukubiki matches 500.. run tellraw @s [{"text":"ポイントが足りません。 ","color":"red","bold":false},{"score":{"name":"@s","objective":"fukubiki"},"color":"yellow","bold":true},{"text":"/500","color":"red","bold":false}]
execute unless score @s fukubiki matches 500.. run playsound entity.villager.no master @s ~ ~ ~
execute unless score @s fukubiki matches 500.. run return 0
loot replace block -251 -60 -16 container.13 loot syateki:fukubiki/random
scoreboard players remove @s fukubiki 500
scoreboard players set @s fukubiki_tick 0
tag @s add fukubiki_roll
