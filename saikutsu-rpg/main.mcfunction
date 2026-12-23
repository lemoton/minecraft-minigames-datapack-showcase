# 【抜粋】採掘RPG全体の常時実行部分（メインループ）。鉱石を掘った判定、鉱石・モンスターのポップ、清算、ショップ、死亡判定、アイテム制限、特殊アイテム解放、NPCの出現・帰還などを毎tick処理している。
# 元ファイル: data/rpg/function/main.mcfunction

#鉱石掘った時の判定
execute as @a at @s if score @s rpg_miner_iron_ore matches 1.. run function rpg:miner/iron_ore_drop
execute as @a at @s if score @s rpg_miner_iron_ore_deep matches 1.. run function rpg:miner/iron_ore_drop
execute as @a at @s if score @s rpg_miner_gold_ore matches 1.. run function rpg:miner/gold_ore_drop
execute as @a at @s if score @s rpg_miner_gold_ore_deep matches 1.. run function rpg:miner/gold_ore_drop
execute as @a at @s if score @s rpg_miner_diamond matches 1.. run function rpg:miner/diamond_ore_drop
execute as @a at @s if score @s rpg_miner_diamond_deep matches 1.. run function rpg:miner/diamond_ore_drop
execute as @a at @s if score @s rpg_miner_emerald matches 1.. run function rpg:miner/emerald_ore_drop
execute as @a at @s if score @s rpg_miner_emerald_deep matches 1.. run function rpg:miner/emerald_ore_drop
execute as @a at @s if score @s rpg_miner_ruby matches 1.. run function rpg:miner/ruby_ore_drop
execute as @a at @s if score @s rpg_miner_ruby_deep matches 1.. run function rpg:miner/ruby_ore_drop
execute as @a at @s if score @s rpg_miner_coal matches 1.. run function rpg:miner/coal_ore_drop
execute as @a at @s if score @s rpg_miner_coal_deep matches 1.. run function rpg:miner/coal_ore_drop
forceload add -135 988

forceload add -832 192 -577 447

#鉱石のポップ
execute as @e[tag=rpg_pop_lvl1] at @s run function rpg:pop_ore/pop_lvl1
execute as @e[tag=rpg_pop_lvl2] at @s run function rpg:pop_ore/pop_lvl2

execute as @a[tag=rpg_player] unless score @s rpg_point_ruiseki matches 0.. run scoreboard players set @s rpg_point_ruiseki 0
#モンスターのポップ
execute store result score $level1_amount rpg_monster if entity @e[tag=lvl1_monster]
execute if score $level1_amount rpg_monster < $level1 rpg_monster run function rpg:monster/lvl1/monster
execute as @e[tag=lvl1_monster] at @s if entity @s[x=-720,z=304,dx=32,dz=32] run function rpg:monster/spread_lvl1
team join rpg_zombie @e[tag=zombie_lvl1]

execute store result score $level2_amount rpg_monster if entity @e[tag=zombie_lvl2]
execute if score $level2_amount rpg_monster < $level2 rpg_monster run function rpg:monster/lvl2/monster_natural
execute as @e[tag=lvl2_monster] at @s if entity @s[x=-720,z=304,dx=32,dz=32] run function rpg:monster/spread_lvl2
team join rpg_zombie @e[tag=zombie_lvl2]
loot replace entity @e[tag=zombie_lvl2] weapon.mainhand loot rpg:enemy/rusty_pickaxe

execute as @e[tag=rpg_pop_monster_lvl2] unless score @s rpg_pop_time matches 0.. run scoreboard players set @s rpg_pop_time 0
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 0 at @s unless entity @e[tag=trial_lvl2,distance=..7] run setblock ~ ~ ~ trial_spawner
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 0 at @s unless entity @e[tag=trial_lvl2,distance=..7] if entity @a[tag=rpg_player,distance=..5] run tellraw @a[tag=rpg_player,distance=..5] {"text":"スポナーが反応した!","color":"red"}
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 0 at @s unless entity @e[tag=trial_lvl2,distance=..7] if entity @a[tag=rpg_player,distance=..5] run playsound minecraft:block.trial_spawner.detect_player master @a[tag=rpg_player,distance=..5] ~ ~ ~ 1 1 1
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 0 at @s unless entity @e[tag=trial_lvl2,distance=..7] if entity @a[tag=rpg_player,distance=..5] run function rpg:monster/lvl2/monster_trial


execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run tellraw @a[tag=rpg_player,distance=..7] {"text":"宝箱が解放された!","color":"yellow"}
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run playsound entity.player.levelup master @a[tag=rpg_player,distance=..7] ~ ~ ~ 1 1 1
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run setblock ~ ~ ~ air
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run function rpg:reset
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run loot insert ~ ~-1 ~ loot rpg:chest/lvl_2
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..7] run scoreboard players set @s rpg_pop_time 12000

execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @a[tag=rpg_player,distance=..20] run kill @e[tag=trial_lvl2,distance=..7]
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @a[tag=rpg_player,distance=..20] run kill @e[type=item,distance=..9]
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @a[tag=rpg_player,distance=..20] run setblock ~ ~ ~ air
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @e[tag=trial_lvl2,distance=..20] run function rpg:reset
execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 12001 at @s unless entity @a[tag=rpg_player,distance=..20] run scoreboard players set @s rpg_pop_time 6000

execute as @e[tag=rpg_pop_monster_lvl2] if score @s rpg_pop_time matches 0..12000 run scoreboard players remove @s rpg_pop_time 1

#計算いろいろ
execute as @a unless entity @s[x=-720,y=-1,z=304,dx=31,dy=5,dz=31] run tag @s remove rpg_muteki
execute as @a[tag=!rpg_muteki] if entity @s[x=-720,y=-1,z=304,dx=31,dy=5,dz=31] run function rpg:kaishu
execute as @a[tag=rpg_player] unless score @s rpg_colle_zombie_head matches 0.. run scoreboard players set @s rpg_colle_zombie_head 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_zombie_head matches 3.. run tag @s remove rpg_un_change_zombie

execute as @a[tag=rpg_player] unless score @s rpg_colle_broken_compass matches 0.. run scoreboard players set @s rpg_colle_broken_compass 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_broken_compass matches 3.. run tag @s remove rpg_un_base_compass

execute as @a[tag=rpg_player] unless score @s rpg_colle_iron_plate matches 0.. run scoreboard players set @s rpg_colle_iron_plate 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_iron_plate matches 20.. run tag @s remove rpg_un_iron_tool

execute as @a[tag=rpg_player] unless score @s rpg_colle_broken_bow matches 0.. run scoreboard players set @s rpg_colle_broken_bow 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_broken_bow matches 20.. run tag @s remove rpg_un_bow

execute as @a[tag=rpg_player] unless score @s rpg_colle_clock matches 0.. run scoreboard players set @s rpg_colle_clock 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_clock matches 7.. run tag @s remove rpg_un_stop_watch

execute as @a[tag=rpg_player] unless score @s rpg_colle_gold_melon matches 0.. run scoreboard players set @s rpg_colle_gold_melon 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_gold_melon matches 7.. run tag @s remove rpg_un_instant_heal
execute as @a[tag=rpg_player] unless score @s rpg_colle_gold_melon matches 14.. run tag @s remove rpg_un_instant_heal_friend

execute as @a[tag=rpg_player] unless score @s rpg_colle_gold_plate matches 0.. run scoreboard players set @s rpg_colle_gold_plate 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_gold_plate matches 20.. run tag @s remove rpg_un_gold_tool

execute as @a[tag=rpg_player] unless score @s rpg_colle_light_powder matches 0.. run scoreboard players set @s rpg_colle_light_powder 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_light_powder matches 7.. run tag @s remove rpg_un_glowing_entity

execute as @a[tag=rpg_player] unless score @s rpg_colle_sugar matches 0.. run scoreboard players set @s rpg_colle_sugar 0
execute as @a[tag=rpg_player] unless score @s rpg_colle_sugar matches 7.. run tag @s remove rpg_un_speed_powder
function rpg:shop/hp/hp_buy_keisan
function rpg:shop/backpack/hp_buy_keisan
function rpg:shop/armor/armor_buy_keisan

#ショップの設定
execute as @a[tag=rpg_player] run function rpg:shop/buy_item
function rpg:shop/buy_sign

#死んだときの判定
execute as @a[tag=rpg_player,x=-131,y=-53,z=893,dx=5,dy=5,dz=5] if score @s death matches 1.. run title @s title {"text":"死んでしまった...","color":"red"}
execute as @a[tag=rpg_player,x=-131,y=-53,z=893,dx=5,dy=5,dz=5] if score @s death matches 1.. at @s unless entity @s[x=-720,z=304,dx=32,dz=32] run playsound entity.villager.no master @s
execute as @a[tag=rpg_player,x=-131,y=-53,z=893,dx=5,dy=5,dz=5] if score @s death matches 1.. run clear @s
execute as @a[tag=rpg_player,x=-131,y=-53,z=893,dx=5,dy=5,dz=5] if score @s death matches 1.. run tp @s -717.0 1.00 320.0 270 0
execute as @a[tag=rpg_player,x=-720,y=0,z=304,dx=32,dy=5,dz=32] if score @s death matches 1.. at @s if entity @s[x=-720,z=304,dx=32,dz=32] run scoreboard players set @s death 0

#エフェクト
execute as @a[tag=rpg_muteki] run effect give @s instant_health 1 0 true
execute as @a[tag=rpg_player] run function rpg:hp
execute as @a[tag=rpg_player] run function rpg:armor

kill @e[type=item,x=-832,y=-64,z=192,dx=256,dy=30,dz=256]

#アイテム関連
execute as @a[team=rpg_zombie] run function rpg:item/cahnge_zombie_main
execute as @a[tag=rpg_player] store result score @s rpg_check_items if items entity @s container.* *[custom_data={"ItemID":"rpg_wooden_pickaxe"}]
execute as @a[tag=rpg_player] if score @s rpg_check_items matches 2.. run tellraw @s {"text":"2個以上持つことはできない!","color":"red"}
execute as @a[tag=rpg_player] if score @s rpg_check_items matches 2.. run clear @s *[custom_data={"ItemID":"rpg_wooden_pickaxe"}] 1
execute as @a[tag=rpg_player] run function rpg:item
execute as @e run scoreboard players remove @s rpg_stopwatch 1
execute as @e[tag=rpg_monster] if score @s rpg_stopwatch matches 1.. run data modify entity @s NoAI set value 1b
execute as @e[tag=rpg_monster] unless score @s rpg_stopwatch matches 1.. run data modify entity @s NoAI set value 0b

#アイテムの制限
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 1.. run item replace entity @s container.9 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 1.. run item replace entity @s container.10 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 1.. run item replace entity @s container.11 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 2.. run item replace entity @s container.12 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 2.. run item replace entity @s container.13 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 2.. run item replace entity @s container.14 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 3.. run item replace entity @s container.15 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 3.. run item replace entity @s container.16 with barrier
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 3.. run item replace entity @s container.17 with barrier

execute as @a[tag=rpg_player] run item replace entity @s container.18 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.19 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.20 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.21 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.22 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.23 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.24 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.25 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.26 with barrier

execute as @a[tag=rpg_player] run item replace entity @s container.27 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.28 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.29 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.30 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.31 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.32 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.33 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.34 with barrier
execute as @a[tag=rpg_player] run item replace entity @s container.35 with barrier
execute as @a[tag=rpg_player] if items entity @s player.cursor barrier run item replace entity @s player.cursor with air
execute as @a[tag=rpg_player] unless score @s rpg_backpack matches 0.. run scoreboard players set @s rpg_backpack 0

#特殊アイテムの解放
execute as @a[tag=rpg_player,tag=!rpg_un_change_zombie] if score @s rpg_colle_zombie_head matches 3.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"迷彩ゾンビ", "color":"gold", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_change_zombie] if score @s rpg_colle_zombie_head matches 3.. run tag @s add rpg_un_change_zombie

execute as @a[tag=rpg_player,tag=!rpg_un_base_compass] if score @s rpg_colle_broken_compass matches 3.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"拠点コンパス", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_base_compass] if score @s rpg_colle_broken_compass matches 3.. run tag @s add rpg_un_base_compass

execute as @a[tag=rpg_player,tag=!rpg_un_iron_tool] if score @s rpg_colle_iron_plate matches 20.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"鉄のつるはし", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_iron_tool] if score @s rpg_colle_iron_plate matches 20.. run tag @s add rpg_un_iron_tool

execute as @a[tag=rpg_player,tag=!rpg_un_bow] if score @s rpg_colle_broken_bow matches 20.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"弓", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_bow] if score @s rpg_colle_broken_bow matches 20.. run tag @s add rpg_un_bow

execute as @a[tag=rpg_player,tag=!rpg_un_stop_watch] if score @s rpg_colle_clock matches 7.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"時を止める時計", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_stop_watch] if score @s rpg_colle_clock matches 7.. run tag @s add rpg_un_stop_watch

execute as @a[tag=rpg_player,tag=!rpg_un_instant_heal] if score @s rpg_colle_gold_melon matches 7.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"回復の粉", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_instant_heal] if score @s rpg_colle_gold_melon matches 7.. run tag @s add rpg_un_instant_heal
execute as @a[tag=rpg_player,tag=!rpg_un_instant_heal_friend] if score @s rpg_colle_gold_melon matches 14.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"癒しの粉", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_instant_heal_friend] if score @s rpg_colle_gold_melon matches 14.. run tag @s add rpg_un_instant_heal_friend

execute as @a[tag=rpg_player,tag=!rpg_un_gold_tool] if score @s rpg_colle_gold_plate matches 20.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"金のつるはし", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_gold_tool] if score @s rpg_colle_gold_plate matches 20.. run tag @s add rpg_un_gold_tool

execute as @a[tag=rpg_player,tag=!rpg_un_glowing_entity] if score @s rpg_colle_light_powder matches 7.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"光の粉", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_glowing_entity] if score @s rpg_colle_light_powder matches 7.. run tag @s add rpg_un_glowing_entity

execute as @a[tag=rpg_player,tag=!rpg_un_speed_powder] if score @s rpg_colle_sugar matches 7.. run tellraw @s [{"text":"アイテム: ","color":"green","bold": false},{"text":"加速の粉", "color":"aqua", "bold":true}, {"text":" が解放されました!","color":"green", "bold": false}]
execute as @a[tag=rpg_player,tag=!rpg_un_speed_powder] if score @s rpg_colle_sugar matches 7.. run tag @s add rpg_un_speed_powder

#表示
execute as @a[tag=rpg_player] run title @s actionbar [{"text":"現在のポイント: ","color":"gold"},{"score":{"name":"@s","objective":"rpg_point"},"color":"green","bold":true},{"text":"pt","color":"green","bold":true}]

#NPC
function rpg:npc/click
execute as @e[tag=rpg_npc] at @s if entity @p[distance=..5,tag=rpg_player] facing entity @p[distance=..5,tag=rpg_player] feet run tp @s ~ ~ ~ ~ ~
 
tp @e[tag=npc_click_compass] @e[tag=npc_compass,sort=nearest,limit=1]
execute unless score $compass npc_timer matches 0.. run scoreboard players set $compass npc_timer 0
execute if score $compass npc_timer matches 0 run tp @e[tag=npc_compass] -704.0 100 320.0
execute if score $compass npc_timer matches 0 if entity @e[tag=npc_compass] run tellraw @a[tag=rpg_player] {"text":"さすらいの採掘士は帰っていった!","color":"green"}
execute if score $compass npc_timer matches 0 run kill @e[tag=npc_compass]
execute if score $compass npc_timer matches 0 run kill @e[tag=npc_click_compass]
execute if score $compass npc_timer matches 0 run tag @a remove npc_compass_trade
execute if score $compass npc_timer matches 0 store result score $compass random run random value 1..3
execute if score $compass npc_timer matches 0 if score $compass random matches 1 run function rpg:npc/compass/summon_compass
execute if score $compass npc_timer matches 0 if entity @e[tag=npc_compass] run scoreboard players set $compass npc_timer 6000
execute if score $compass npc_timer matches 0 unless entity @e[tag=npc_compass] run scoreboard players set $compass npc_timer 1200
scoreboard players remove $compass npc_timer 1

tp @e[tag=npc_click_iron_plate] @e[tag=npc_iron_plate,sort=nearest,limit=1]
execute unless score $iron_plate npc_timer matches 0.. run scoreboard players set $iron_plate npc_timer 0
execute if score $iron_plate npc_timer matches 0 run tp @e[tag=npc_iron_plate] -704.0 100 320.0
execute if score $iron_plate npc_timer matches 0 if entity @e[tag=npc_iron_plate] run tellraw @a[tag=rpg_player] {"text":"さすらいの狩人は帰っていった!","color":"green"}
execute if score $iron_plate npc_timer matches 0 run kill @e[tag=npc_iron_plate]
execute if score $iron_plate npc_timer matches 0 run kill @e[tag=npc_click_iron_plate]
execute if score $iron_plate npc_timer matches 0 run tag @a remove npc_iron_plate_trade
execute if score $iron_plate npc_timer matches 0 store result score $iron_plate random run random value 1..3
execute if score $iron_plate npc_timer matches 0 if score $iron_plate random matches 1 run function rpg:npc/iron_plate/summon_iron_plate
execute if score $iron_plate npc_timer matches 0 if entity @e[tag=npc_iron_plate] run scoreboard players set $iron_plate npc_timer 6000
execute if score $iron_plate npc_timer matches 0 unless entity @e[tag=npc_iron_plate] run scoreboard players set $iron_plate npc_timer 1200
scoreboard players remove $iron_plate npc_timer 1

tp @e[tag=npc_click_gold_melon] @e[tag=npc_gold_melon,sort=nearest,limit=1]
execute unless score $gold_melon npc_timer matches 0.. run scoreboard players set $gold_melon npc_timer 0
execute if score $gold_melon npc_timer matches 0 run tp @e[tag=npc_gold_melon] -704.0 100 320.0
execute if score $gold_melon npc_timer matches 0 if entity @e[tag=npc_gold_melon] run tellraw @a[tag=rpg_player] {"text":"さすらいの錬金術師は帰っていった!","color":"green"}
execute if score $gold_melon npc_timer matches 0 run kill @e[tag=npc_gold_melon]
execute if score $gold_melon npc_timer matches 0 run kill @e[tag=npc_click_gold_melon]
execute if score $gold_melon npc_timer matches 0 run tag @a remove npc_gold_melon_trade
execute if score $gold_melon npc_timer matches 0 store result score $gold_melon random run random value 1..3
execute if score $gold_melon npc_timer matches 0 if score $gold_melon random matches 1 run function rpg:npc/gold_melon/summon_gold_melon
execute if score $gold_melon npc_timer matches 0 if entity @e[tag=npc_gold_melon] run scoreboard players set $gold_melon npc_timer 6000
execute if score $gold_melon npc_timer matches 0 unless entity @e[tag=npc_gold_melon] run scoreboard players set $gold_melon npc_timer 1200
scoreboard players remove $gold_melon npc_timer 1

tp @e[tag=npc_click_rusty_pickaxe] @e[tag=npc_rusty_pickaxe,sort=nearest,limit=1]
execute unless score $rusty_pickaxe npc_timer matches 0.. run scoreboard players set $rusty_pickaxe npc_timer 0
execute if score $rusty_pickaxe npc_timer matches 0 run tp @e[tag=npc_rusty_pickaxe] -704.0 100 320.0
execute if score $rusty_pickaxe npc_timer matches 0 if entity @e[tag=npc_rusty_pickaxe] run tellraw @a[tag=rpg_player] {"text":"さすらいの錬金術師は帰っていった!","color":"green"}
execute if score $rusty_pickaxe npc_timer matches 0 run kill @e[tag=npc_rusty_pickaxe]
execute if score $rusty_pickaxe npc_timer matches 0 run kill @e[tag=npc_click_rusty_pickaxe]
execute if score $rusty_pickaxe npc_timer matches 0 run tag @a remove npc_rusty_pickaxe_trade
execute if score $rusty_pickaxe npc_timer matches 0 store result score $rusty_pickaxe random run random value 1..3
execute if score $rusty_pickaxe npc_timer matches 0 if score $rusty_pickaxe random matches 1 run function rpg:npc/rusty_pickaxe/summon_rusty_pickaxe
execute if score $rusty_pickaxe npc_timer matches 0 if entity @e[tag=npc_rusty_pickaxe] run scoreboard players set $rusty_pickaxe npc_timer 6000
execute if score $rusty_pickaxe npc_timer matches 0 unless entity @e[tag=npc_rusty_pickaxe] run scoreboard players set $rusty_pickaxe npc_timer 1200
scoreboard players remove $rusty_pickaxe npc_timer 1

tp @e[tag=npc_click_emerald] @e[tag=npc_emerald,sort=nearest,limit=1]
execute unless score $emerald npc_timer matches 0.. run scoreboard players set $emerald npc_timer 0
execute if score $emerald npc_timer matches 0 run tp @e[tag=npc_emerald] -704.0 100 320.0
execute if score $emerald npc_timer matches 0 if entity @e[tag=npc_emerald] run tellraw @a[tag=rpg_player] {"text":"怪しげなツールマニアは帰っていった!","color":"green"}
execute if score $emerald npc_timer matches 0 run kill @e[tag=npc_emerald]
execute if score $emerald npc_timer matches 0 run kill @e[tag=npc_click_emerald]
execute if score $emerald npc_timer matches 0 run tag @a remove npc_emerald_trade
execute if score $emerald npc_timer matches 0 store result score $emerald random run random value 1..3
execute if score $emerald npc_timer matches 0 if score $emerald random matches 1 run function rpg:npc/emerald/summon_emerald
execute if score $emerald npc_timer matches 0 if entity @e[tag=npc_emerald] run scoreboard players set $emerald npc_timer 6000
execute if score $emerald npc_timer matches 0 unless entity @e[tag=npc_emerald] run scoreboard players set $emerald npc_timer 1200
scoreboard players remove $emerald npc_timer 1

tp @e[tag=npc_click_gold_plate] @e[tag=npc_gold_plate,sort=nearest,limit=1]
execute unless score $gold_plate npc_timer matches 0.. run scoreboard players set $gold_plate npc_timer 0
execute if score $gold_plate npc_timer matches 0 run tp @e[tag=npc_gold_plate] -704.0 100 320.0
execute if score $gold_plate npc_timer matches 0 if entity @e[tag=npc_gold_plate] run tellraw @a[tag=rpg_player] {"text":"採掘士気取りの探検家は帰っていった!","color":"green"}
execute if score $gold_plate npc_timer matches 0 run kill @e[tag=npc_gold_plate]
execute if score $gold_plate npc_timer matches 0 run kill @e[tag=npc_click_gold_plate]
execute if score $gold_plate npc_timer matches 0 run tag @a remove npc_gold_plate_trade
execute if score $gold_plate npc_timer matches 0 store result score $gold_plate random run random value 1..3
execute if score $gold_plate npc_timer matches 0 if score $gold_plate random matches 1 run function rpg:npc/gold_plate/summon_gold_plate
execute if score $gold_plate npc_timer matches 0 if entity @e[tag=npc_gold_plate] run scoreboard players set $gold_plate npc_timer 6000
execute if score $gold_plate npc_timer matches 0 unless entity @e[tag=npc_gold_plate] run scoreboard players set $gold_plate npc_timer 1200
scoreboard players remove $gold_plate npc_timer 1

#鑑定
execute as @a[tag=rpg_muteki] if items entity @s hotbar.* *[custom_data={"ItemID":"rpg_rusty_pickaxe"}] run function rpg:item/copper

#スキン
execute as @a[tag=rpg_player] run function skin:start