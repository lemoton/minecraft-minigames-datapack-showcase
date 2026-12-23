# 【抜粋】ショップ画面の項目選択。選んだ項目に応じてクリック音を鳴らし、画面遷移を音と表示の両方で分かるようにしている。場所（ショップの種類）によって遷移先が変わる。
# 元ファイル: data/lemobato/function/shop/choice.mcfunction

execute if items entity @s player.cursor wooden_sword[custom_data={lemobato_shopID:"craft_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor wooden_sword[custom_data={lemobato_shopID:"craft_choice"}] run scoreboard players set @s lemobato_shop 1

execute if items entity @s player.cursor red_stained_glass_pane[custom_data={lemobato_shopID:"back"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor red_stained_glass_pane[custom_data={lemobato_shopID:"back"}] run scoreboard players set @s lemobato_shop 0

execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] if entity @n[type=chest_minecart,tag=weapon_up_1,distance=..5] run scoreboard players set @s lemobato_shop 2

execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] if entity @n[type=chest_minecart,tag=weapon_up_2,distance=..5] run scoreboard players set @s lemobato_shop 3

execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:"upgrade_choice"}] if entity @n[type=chest_minecart,tag=weapon_up_3,distance=..5] run scoreboard players set @s lemobato_shop 4

execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"support_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"support_choice"}] if entity @n[type=chest_minecart,tag=item_buy_1,distance=..5] run scoreboard players set @s lemobato_shop 6
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"support_choice"}] if entity @n[type=chest_minecart,tag=item_buy_2,distance=..5] run scoreboard players set @s lemobato_shop 7

execute if items entity @s player.cursor amethyst_cluster[custom_data={lemobato_shopID:"support_upgrade_choice"}] run playsound ui.button.click master @s ~ ~ ~ 100 1 0 
execute if items entity @s player.cursor amethyst_cluster[custom_data={lemobato_shopID:"support_upgrade_choice"}] if entity @n[type=chest_minecart,tag=item_up_1,distance=..5] run scoreboard players set @s lemobato_shop 5
execute if items entity @s player.cursor amethyst_cluster[custom_data={lemobato_shopID:"support_upgrade_choice"}] if entity @n[type=chest_minecart,tag=item_up_2,distance=..5] run scoreboard players set @s lemobato_shop 8
execute if items entity @s player.cursor amethyst_cluster[custom_data={lemobato_shopID:"support_upgrade_choice"}] if entity @n[type=chest_minecart,tag=item_up_3,distance=..5] run scoreboard players set @s lemobato_shop 9
execute if items entity @s player.cursor amethyst_cluster[custom_data={lemobato_shopID:"support_upgrade_choice"}] if entity @n[type=chest_minecart,tag=item_up_4,distance=..5] run scoreboard players set @s lemobato_shop 10
