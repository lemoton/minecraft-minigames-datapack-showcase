# 【抜粋】ミニバトの試合進行全体。開始カウントダウン、チェスト更新タイマー、救援物資（ケアパッケージ）、マップギミックなどを処理する。チェスト更新が2回行われた後は、最大体力を大きく下げたサドンデス状態にして試合を速める。
# 元ファイル: data/minibatorowa/function/create.mcfunction

#タイム関連
execute if score $repop second matches 123 if score 1s second matches 1 run title @a[tag=minibato] title "3..."
execute as @a[tag=minibato] at @s if score $repop second matches 123 if score 1s second matches 1 run playsound minecraft:block.note_block.hat master @s
execute as @a[tag=minibato] at @s if score $repop second matches 123 if score 1s second matches 1 run playsound minecraft:block.note_block.pling master @s
execute if score $repop second matches 122 if score 1s second matches 1 run title @a[tag=minibato] title "2..."
execute as @a[tag=minibato] at @s if score $repop second matches 122 if score 1s second matches 1 run playsound minecraft:block.note_block.hat master @s
execute as @a[tag=minibato] at @s if score $repop second matches 122 if score 1s second matches 1 run playsound minecraft:block.note_block.pling master @s
execute if score $repop second matches 121 if score 1s second matches 1 run title @a[tag=minibato] title "1..."
execute as @a[tag=minibato] at @s if score $repop second matches 121 if score 1s second matches 1 run playsound minecraft:block.note_block.hat master @s
execute as @a[tag=minibato] at @s if score $repop second matches 121 if score 1s second matches 1 run playsound minecraft:block.note_block.pling master @s
execute if score $repop second matches 121 if score 1s second matches 19 run title @a[tag=minibato] title "START!!"
execute if score $repop second matches 121 if score 1s second matches 19 if score $minibato game matches 1 run function minibatorowa:item_reset_map01
execute if score $repop second matches 121 if score 1s second matches 19 if score $minibato game matches 2 run function minibatorowa:item_reset_map02
execute if score $repop second matches 121 if score 1s second matches 19 if score $minibato game matches 3 run function minibatorowa:item_reset_map03
execute if score $repop second matches 121 if score 1s second matches 19 if score $minibato game matches 4..5 run function minibatorowa:item_reset_map045
execute as @a[tag=minibato] at @s if score $repop second matches 121 if score 1s second matches 19 run playsound minecraft:block.note_block.bell master @s
execute if score $repop second matches 120 run bossbar set minecraft:repop visible true
execute if score $repop second matches 60 if score 1s second matches 1 run tellraw @a[tag=minibato] {"text": "ケアパッケージが落ちてきた!","color": "yellow"}
execute if score $repop second matches 60 if score 1s second matches 1 run function minibatorowa:package
execute if score $repop second matches 0 if score 1s second matches 1 run scoreboard players add $minibato_pe second 1
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato_pe second matches 2.. run tellraw @a[tag=minibato] {"text": "戦闘時間が長すぎる!最大体力が大きく減少した","color": "red","bold": true}
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato_pe second matches 2.. as @a[tag=minibato,tag=aliver] run attribute @s max_health base set 6
execute if score $repop second matches 0 if score 1s second matches 1 run tellraw @a[tag=minibato] {"text": "ケアパッケージが落ちてきた!","color": "yellow"}
execute if score $repop second matches 0 if score 1s second matches 1 run function minibatorowa:package
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato game matches 1 run function minibatorowa:item_reset_map01
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato game matches 2 run function minibatorowa:item_reset_map02
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato game matches 3 run function minibatorowa:item_reset_map03
execute if score $repop second matches 0 if score 1s second matches 1 if score $minibato game matches 4..5 run function minibatorowa:item_reset_map045
execute if score $repop second matches 0 if score 1s second matches 1 run scoreboard players set $repop second 120
execute if score $repop second matches -7 if score 1s second matches 1 run spawnpoint @a[tag=minibato] -128 -59 896
execute if score $repop second matches -7 if score 1s second matches 1 run tp @a[tag=minibato] -142.5 -59 975.5
execute if score $repop second matches -7 if score 1s second matches 1 run gamemode adventure @a[tag=minibato]
execute if score $repop second matches -7 if score 1s second matches 1 run setblock -116 -59 959 air

execute if score $repop second matches 120 if score $amemori second matches 1 if score $minibato game matches 3 run setblock 379 -32 -132 redstone_block
execute if score $repop second matches 120 if score $amemori second matches 1 if score $minibato game matches 3 run particle explosion_emitter 383 -48 -129 3 3 3 1 3 force @a
execute if score $repop second matches 90 if score $amemori second matches 1 if score $minibato game matches 3 run setblock 379 -31 -132 redstone_block
execute if score $repop second matches 90 if score $amemori second matches 1 if score $minibato game matches 3 run particle explosion_emitter 383 -48 -129 3 3 3 1 3 force @a
execute if score $repop second matches 60 if score $amemori second matches 1 if score $minibato game matches 3 run setblock 379 -30 -132 redstone_block
execute if score $repop second matches 60 if score $amemori second matches 1 if score $minibato game matches 3 run particle explosion_emitter 383 -48 -129 3 3 3 1 3 force @a
execute if score $repop second matches 30 if score $amemori second matches 1 if score $minibato game matches 3 run setblock 379 -29 -132 redstone_block
execute if score $repop second matches 30 if score $amemori second matches 1 if score $minibato game matches 3 run particle explosion_emitter 383 -48 -129 3 3 3 1 3 force @a
execute if score $repop second matches 0 if score $amemori second matches 1 if score $minibato game matches 3 run setblock 379 -28 -132 redstone_block
execute if score $repop second matches 0 if score $amemori second matches 1 if score $minibato game matches 3 run particle explosion_emitter 383 -48 -129 3 3 3 1 3 force @a

#デスボックスの中身設定
#赤
item replace block 334 -60 -64 container.0 from entity @a[tag=team_red,limit=1] hotbar.0
item replace block 334 -60 -64 container.1 from entity @a[tag=team_red,limit=1] hotbar.1
item replace block 334 -60 -64 container.2 from entity @a[tag=team_red,limit=1] hotbar.2
item replace block 334 -60 -64 container.3 from entity @a[tag=team_red,limit=1] hotbar.3
item replace block 334 -60 -64 container.4 from entity @a[tag=team_red,limit=1] hotbar.4
item replace block 334 -60 -64 container.5 from entity @a[tag=team_red,limit=1] hotbar.5
item replace block 334 -60 -64 container.6 from entity @a[tag=team_red,limit=1] hotbar.6
item replace block 334 -60 -64 container.7 from entity @a[tag=team_red,limit=1] hotbar.7
item replace block 334 -60 -64 container.8 from entity @a[tag=team_red,limit=1] hotbar.8
item replace block 334 -60 -64 container.13 from entity @a[tag=team_red,limit=1] weapon.offhand

#青
item replace block 336 -60 -64 container.0 from entity @a[tag=team_blue,limit=1] hotbar.0
item replace block 336 -60 -64 container.1 from entity @a[tag=team_blue,limit=1] hotbar.1
item replace block 336 -60 -64 container.2 from entity @a[tag=team_blue,limit=1] hotbar.2
item replace block 336 -60 -64 container.3 from entity @a[tag=team_blue,limit=1] hotbar.3
item replace block 336 -60 -64 container.4 from entity @a[tag=team_blue,limit=1] hotbar.4
item replace block 336 -60 -64 container.5 from entity @a[tag=team_blue,limit=1] hotbar.5
item replace block 336 -60 -64 container.6 from entity @a[tag=team_blue,limit=1] hotbar.6
item replace block 336 -60 -64 container.7 from entity @a[tag=team_blue,limit=1] hotbar.7
item replace block 336 -60 -64 container.8 from entity @a[tag=team_blue,limit=1] hotbar.8
item replace block 336 -60 -64 container.13 from entity @a[tag=team_blue,limit=1] weapon.offhand

#黄色
item replace block 338 -60 -64 container.0 from entity @a[tag=team_yellow,limit=1] hotbar.0
item replace block 338 -60 -64 container.1 from entity @a[tag=team_yellow,limit=1] hotbar.1
item replace block 338 -60 -64 container.2 from entity @a[tag=team_yellow,limit=1] hotbar.2
item replace block 338 -60 -64 container.3 from entity @a[tag=team_yellow,limit=1] hotbar.3
item replace block 338 -60 -64 container.4 from entity @a[tag=team_yellow,limit=1] hotbar.4
item replace block 338 -60 -64 container.5 from entity @a[tag=team_yellow,limit=1] hotbar.5
item replace block 338 -60 -64 container.6 from entity @a[tag=team_yellow,limit=1] hotbar.6
item replace block 338 -60 -64 container.7 from entity @a[tag=team_yellow,limit=1] hotbar.7
item replace block 338 -60 -64 container.8 from entity @a[tag=team_yellow,limit=1] hotbar.8
item replace block 338 -60 -64 container.13 from entity @a[tag=team_yellow,limit=1] weapon.offhand
#緑
item replace block 340 -60 -64 container.0 from entity @a[tag=team_green,limit=1] hotbar.0
item replace block 340 -60 -64 container.1 from entity @a[tag=team_green,limit=1] hotbar.1
item replace block 340 -60 -64 container.2 from entity @a[tag=team_green,limit=1] hotbar.2
item replace block 340 -60 -64 container.3 from entity @a[tag=team_green,limit=1] hotbar.3
item replace block 340 -60 -64 container.4 from entity @a[tag=team_green,limit=1] hotbar.4
item replace block 340 -60 -64 container.5 from entity @a[tag=team_green,limit=1] hotbar.5
item replace block 340 -60 -64 container.6 from entity @a[tag=team_green,limit=1] hotbar.6
item replace block 340 -60 -64 container.7 from entity @a[tag=team_green,limit=1] hotbar.7
item replace block 340 -60 -64 container.8 from entity @a[tag=team_green,limit=1] hotbar.8
item replace block 340 -60 -64 container.13 from entity @a[tag=team_green,limit=1] weapon.offhand

#デスボックス
execute as @a[tag=minibato,tag=!aliver,tag=!minibato_kansen] if score $repop second matches -2..120 run gamemode spectator @s

execute as @a unless entity @s[tag=minibato,tag=aliver] run scoreboard players reset @s 3kil

execute as @a[tag=minibato,tag=aliver,scores={death=1}] at @s if score $player game matches 2 as @a[tag=minibato,tag=aliver,scores={death=0}] run function finisher:execute
#赤
execute as @a[tag=team_red,limit=1] at @s if score @s death matches 1 run clone 334 -60 -64 334 -60 -64 ~ ~ ~
execute as @a[tag=team_red,limit=1] at @s if score @s death matches 1 run tag @s remove aliver
execute as @a[tag=team_red,limit=1] at @s if score @s death matches 1 run scoreboard players reset @s death

#青
execute as @a[tag=team_blue,limit=1] at @s if score @s death matches 1 run clone 336 -60 -64 336 -60 -64 ~ ~ ~
execute as @a[tag=team_blue,limit=1] at @s if score @s death matches 1 run tag @s remove aliver
execute as @a[tag=team_blue,limit=1] at @s if score @s death matches 1 run scoreboard players reset @s death

#黄
execute as @a[tag=team_yellow,limit=1] at @s if score @s death matches 1 run clone 338 -60 -64 338 -60 -64 ~ ~ ~
execute as @a[tag=team_yellow,limit=1] at @s if score @s death matches 1 run tag @s remove aliver
execute as @a[tag=team_yellow,limit=1] at @s if score @s death matches 1 run scoreboard players reset @s death

#緑
execute as @a[tag=team_green,limit=1] at @s if score @s death matches 1 run clone 340 -60 -64 340 -60 -64 ~ ~ ~
execute as @a[tag=team_green,limit=1] at @s if score @s death matches 1 run tag @s remove aliver
execute as @a[tag=team_green,limit=1] at @s if score @s death matches 1 run scoreboard players reset @s death

clear @a[tag=minibato,tag=!aliver,tag=!minibato_kansen,tag=now_game]

#勝利以外の進捗
execute as @a[tag=minibato,tag=aliver] run function minibatorowa:advancement/etc

#勝利判定
execute unless score $minibato game matches 2 unless score $minibato game matches 0 store result score $player game if entity @a[tag=minibato,tag=aliver]
execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato,tag=aliver] if score $player game matches 1 run title @a[tag=minibato] title [{"selector":"@s","color": "yellow","bold": true},{"text": "の勝利!!","color": "yellow"}]
execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato,tag=aliver] if score $player game matches 1 if entity @s[nbt={Health:20.0f}] run advancement grant @s only minibatorowa:minibato/pafe
execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato,tag=aliver] if score $player game matches 1 if entity @s[nbt={Health:1.0f}] run advancement grant @s only minibatorowa:minibato/almost_die
execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato,tag=aliver] if score $player game matches 1 run function minibatorowa:advancement/win_main

execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato,tag=aliver] if score $player game matches 1 run scoreboard players add @s minibato_winner 1
execute unless score $minibato game matches 2 unless score $minibato game matches 0 as @a[tag=minibato] at @s if score $player game matches 1 run playsound minecraft:ui.toast.challenge_complete master @s
execute unless score $minibato game matches 2 unless score $minibato game matches 0 if score $player game matches 1 run function minibatorowa:finich

execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 run title @a[tag=minibato] title [{"text":"緑チーム","color": "green"},{"text": "の勝利!!","color": "yellow"}]
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 run title @a[tag=minibato] title [{"text":"紫チーム","color": "red"},{"text": "の勝利!!","color": "yellow"}]

execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamB] run function minibatorowa:advancement/win_main
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamA] run function minibatorowa:advancement/win_main
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamB] if entity @s[nbt={Health:20.0f}] run advancement grant @s only minibatorowa:minibato/pafe
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamA] if entity @s[nbt={Health:20.0f}] run advancement grant @s only minibatorowa:minibato/pafe
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamB] if entity @s[nbt={Health:1.0f}] run advancement grant @s only minibatorowa:minibato/almost_die
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamA] if entity @s[nbt={Health:1.0f}] run advancement grant @s only minibatorowa:minibato/almost_die

execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamB] run scoreboard players add @s minibato_winner 1
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 as @a[tag=minibato,team=teamA] run scoreboard players add @s minibato_winner 1

execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 run playsound minecraft:ui.toast.challenge_complete master @s
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamB,tag=aliver] unless score $repop second matches ..-1 run function minibatorowa:finich

execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 run playsound minecraft:ui.toast.challenge_complete master @s
execute if score $minibato game matches 2 unless entity @a[tag=minibato,team=teamA,tag=aliver] unless score $repop second matches ..-1 run function minibatorowa:finich


#アイテム
item replace entity @a[tag=minibato] container.9 with barrier
item replace entity @a[tag=minibato] container.10 with barrier
item replace entity @a[tag=minibato] container.11 with barrier
item replace entity @a[tag=minibato] container.12 with barrier
item replace entity @a[tag=minibato] container.13 with barrier
item replace entity @a[tag=minibato] container.14 with barrier
item replace entity @a[tag=minibato] container.15 with barrier
item replace entity @a[tag=minibato] container.16 with barrier
item replace entity @a[tag=minibato] container.17 with barrier
item replace entity @a[tag=minibato] container.18 with barrier
item replace entity @a[tag=minibato] container.19 with barrier
item replace entity @a[tag=minibato] container.20 with barrier
item replace entity @a[tag=minibato] container.21 with barrier
item replace entity @a[tag=minibato] container.22 with barrier
item replace entity @a[tag=minibato] container.23 with barrier
item replace entity @a[tag=minibato] container.24 with barrier
item replace entity @a[tag=minibato] container.25 with barrier
item replace entity @a[tag=minibato] container.26 with barrier
item replace entity @a[tag=minibato] container.27 with barrier
item replace entity @a[tag=minibato] container.28 with barrier
item replace entity @a[tag=minibato] container.29 with barrier
item replace entity @a[tag=minibato] container.30 with barrier
item replace entity @a[tag=minibato] container.31 with barrier
item replace entity @a[tag=minibato] container.32 with barrier
item replace entity @a[tag=minibato] container.33 with barrier
item replace entity @a[tag=minibato] container.34 with barrier
item replace entity @a[tag=minibato] container.35 with barrier
item replace entity @a[tag=minibato] container.36 with barrier


execute as @a[tag=minibato,team=teamA] unless entity @s[nbt={active_effects:[{id:"minecraft:invisibility"}]}] run item replace entity @s armor.head with purple_stained_glass
execute as @a[tag=minibato,team=teamB] unless entity @s[nbt={active_effects:[{id:"minecraft:invisibility"}]}] run item replace entity @s armor.head with green_stained_glass

#ステージギミック
execute if score $minibato game matches 3 as @a[tag=minibato,tag=aliver,x=415,y=-60,z=-72,dx=1,dy=1,dz=1] run particle poof 416.0 -60 -71.0 1 1 0 0 100 force @a
execute if score $minibato game matches 3 as @a[tag=minibato,tag=aliver,x=415,y=-60,z=-121,dx=1,dy=1,dz=1] run particle poof 416.0 -60 -121.0 1 1 0 0 100 force @a
execute if score $minibato game matches 3 as @a[tag=minibato,tag=aliver,x=440,y=-60,z=-97,dx=1,dy=1,dz=1] run particle poof 441.0 -60 -96.0 0 1 1 0 100 force @a
execute if score $minibato game matches 3 as @a[tag=minibato,tag=aliver,x=392,y=-60,z=-97,dx=1,dy=1,dz=1] run particle poof 391.0 -60 -96.0 0 1 1 0 100 force @a

execute if score $minibato game matches 3 if score $amemori second matches 120 run setblock 380 -32 -131 redstone_block
execute if score $minibato game matches 3 if score $amemori second matches 120 run particle minecraft:explosion_emitter 383 -48 -128 1 1 1 0 10 force @a[tag=minibato]
execute if score $minibato game matches 3 if score $amemori second matches 90 run setblock 380 -31 -131 redstone_block
execute if score $minibato game matches 3 if score $amemori second matches 90 run particle minecraft:explosion_emitter 383 -48 -128 1 1 1 0 10 force @a[tag=minibato]
execute if score $minibato game matches 3 if score $amemori second matches 60 run setblock 380 -30 -131 redstone_block
execute if score $minibato game matches 3 if score $amemori second matches 60 run particle minecraft:explosion_emitter 383 -48 -128 1 1 1 0 10 force @a[tag=minibato]
execute if score $minibato game matches 3 if score $amemori second matches 30 run setblock 380 -29 -131 redstone_block
execute if score $minibato game matches 3 if score $amemori second matches 30 run particle minecraft:explosion_emitter 383 -48 -128 1 1 1 0 10 force @a[tag=minibato]
execute if score $minibato game matches 3 if score $amemori second matches 0 run setblock 380 -28 -131 redstone_block
execute if score $minibato game matches 3 if score $amemori second matches 0 run particle minecraft:explosion_emitter 383 -48 -128 1 1 1 0 10 force @a[tag=minibato]

#ケアぱっけ
execute as @e[tag=package] at @s run particle minecraft:dragon_breath ~ ~ ~ 0 30 0 0 50 force @a[tag=minibato]

