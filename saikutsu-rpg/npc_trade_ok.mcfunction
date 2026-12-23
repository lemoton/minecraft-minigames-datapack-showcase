# 【抜粋】NPC納品依頼の判定。持ち物の空き、NPCとの距離、納品アイテム数、交換済みかを順に確認し、条件を満たさなければ理由をメッセージと音で伝えて中断する。
# 元ファイル: data/rpg/function/npc/compass/trade_ok.mcfunction

#持ち物がいっぱいだった時
execute if items entity @s hotbar.0 * if items entity @s hotbar.1 * if items entity @s hotbar.2 * if items entity @s hotbar.3 * if items entity @s hotbar.4 * if items entity @s hotbar.5 * if items entity @s hotbar.6 * if items entity @s hotbar.7 * if items entity @s hotbar.8 * run tellraw @s {"text":"持ち物がいっぱいだ!","color":"red"}
execute if items entity @s hotbar.0 * if items entity @s hotbar.1 * if items entity @s hotbar.2 * if items entity @s hotbar.3 * if items entity @s hotbar.4 * if items entity @s hotbar.5 * if items entity @s hotbar.6 * if items entity @s hotbar.7 * if items entity @s hotbar.8 * at @s run playsound entity.villager.no master @s ~ ~ ~ 1 1 1
execute if items entity @s hotbar.0 * if items entity @s hotbar.1 * if items entity @s hotbar.2 * if items entity @s hotbar.3 * if items entity @s hotbar.4 * if items entity @s hotbar.5 * if items entity @s hotbar.6 * if items entity @s hotbar.7 * if items entity @s hotbar.8 * at @s run return fail
#近くにいない
execute at @s unless entity @e[tag=npc_compass,distance=..5] run tellraw @s {"text":"取引する人が近くにいない!","color":"red"}
execute at @s unless entity @e[tag=npc_compass,distance=..5] run playsound entity.villager.no master @s ~ ~ ~ 1 1 1
execute at @s unless entity @e[tag=npc_compass,distance=..5] run return fail

#足りない
scoreboard players set @s rpg_check_items 0
execute store result score @s rpg_check_items if items entity @s container.* *[custom_data={"ItemID":"rpg_coal"}]
execute if score @s rpg_check_items matches ..9 run tellraw @s {"text":"アイテムが足りません!","color":"red"}
execute if score @s rpg_check_items matches ..9 at @s run playsound entity.villager.no master @s ~ ~ ~ 1 1 1
execute if score @s rpg_check_items matches ..9 run return fail

#交換済
execute if entity @s[tag=npc_compass_trade] run tellraw @s {"text":" [さすらいの採掘士] 君とはもう交換したよ!"}
execute if entity @s[tag=npc_compass_trade] at @s run playsound entity.villager.no master @s ~ ~ ~ 1 1 1
execute if entity @s[tag=npc_compass_trade] run return fail
#成功
loot give @s loot rpg:cash_item/broken_compass
tellraw @s {"text":" [さすらいの採掘士] お!ありがとう!"}
tellraw @s {"text":" [さすらいの採掘士] これで今日のノルマは達成できそう!"}
execute at @s run playsound entity.player.levelup master @s ~ ~ ~ 1 1.5 1
clear @s *[custom_data={"ItemID":"rpg_coal"}] 10
tag @s add npc_compass_trade
