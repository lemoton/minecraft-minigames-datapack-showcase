# 【抜粋】ショップで購入・強化するときの振り分け。カーソルで持ったアイテムのIDを見て、対応する購入・強化処理を呼び出す。
# 元ファイル: data/lemobato/function/shop/buy_up.mcfunction

#1
execute if items entity @s player.cursor wooden_axe[custom_data={lemobato_shopID:"wooden_axe"}] run function lemobato:buy_up/buy/wooden_axe
execute if items entity @s player.cursor wooden_hoe[custom_data={lemobato_shopID:"wooden_hoe"}] run function lemobato:buy_up/buy/wooden_hoe
execute if items entity @s player.cursor wooden_sword[custom_data={lemobato_shopID:"wooden_sword"}] run function lemobato:buy_up/buy/wooden_sword
execute if items entity @s player.cursor crossbow[custom_data={lemobato_shopID:"crossbow"}] run function lemobato:buy_up/buy/crossbow
execute if items entity @s player.cursor leather_chestplate[custom_data={lemobato_shopID:"leather_chestplate"}] run function lemobato:buy_up/buy/leather_chestplate
execute if items entity @s player.cursor arrow[custom_data={lemobato_shopID:"arrow"}] run function lemobato:buy_up/buy/arrow

#2
execute if items entity @s player.cursor iron_axe[custom_data={lemobato_shopID:"iron_axe"}] run function lemobato:buy_up/up/weapon/iron_axe
execute if items entity @s player.cursor iron_hoe[custom_data={lemobato_shopID:"iron_hoe"}] run function lemobato:buy_up/up/weapon/iron_hoe
execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:iron_sword}] run function lemobato:buy_up/up/weapon/iron_sword
execute if items entity @s player.cursor iron_chestplate[custom_data={lemobato_shopID:iron_chestplate}] run function lemobato:buy_up/up/armor_amulet/iron_chestplate

#3
execute if items entity @s player.cursor diamond_axe[custom_data={lemobato_shopID:diamond_axe}] run function lemobato:buy_up/up/weapon/diamond_axe
execute if items entity @s player.cursor crossbow[custom_data={lemobato_shopID:crossbow_quick}] run function lemobato:buy_up/up/weapon/crossbow_quick
execute if items entity @s player.cursor diamond_sword[custom_data={lemobato_shopID:diamond_sword}] run function lemobato:buy_up/up/weapon/diamond_sword
execute if items entity @s player.cursor diamond_hoe[custom_data={lemobato_shopID:diamond_hoe}] run function lemobato:buy_up/up/weapon/diamond_hoe
execute if items entity @s player.cursor diamond_chestplate[custom_data={lemobato_shopID:"diamond_chestplate"}] run function lemobato:buy_up/up/armor_amulet/diamond_chestplate
#4
execute if items entity @s player.cursor iron_axe[custom_data={lemobato_shopID:iron_axe_speed}] run function lemobato:buy_up/up/weapon/iron_axe_speed
execute if items entity @s player.cursor iron_hoe[custom_data={lemobato_shopID:iron_hoe_drain}] run function lemobato:buy_up/up/weapon/iron_hoe_drain
execute if items entity @s player.cursor iron_sword[custom_data={lemobato_shopID:iron_sword_fire}] run function lemobato:buy_up/up/weapon/iron_sword_fire
execute if items entity @s player.cursor iron_chestplate[custom_data={lemobato_shopID:iron_chestplate_boudan}] run function lemobato:buy_up/up/armor_amulet/iron_chestplate_boudan

#5
execute if items entity @s player.cursor blade_pottery_sherd[custom_data={lemobato_shopID:"power_amulet_re"}] run function lemobato:buy_up/up/armor_amulet/power_amulet_re
execute if items entity @s player.cursor howl_pottery_sherd[custom_data={lemobato_shopID:"speed_amulet_re"}] run function lemobato:buy_up/up/armor_amulet/speed_amulet_re
execute if items entity @s player.cursor prize_pottery_sherd[custom_data={lemobato_shopID:"armor_amulet_re"}] run function lemobato:buy_up/up/armor_amulet/armor_amulet_re

#6
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"fire_crystal"}] run function lemobato:buy_up/buy/fire_crystal
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"water_crystal"}] run function lemobato:buy_up/buy/water_crystal
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"lightning_crystal"}] run function lemobato:buy_up/buy/lightning_crystal
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"wind_crystal"}] run function lemobato:buy_up/buy/wind_crystal

#7
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"otakun_slimeball"}] run function lemobato:buy_up/buy/otakun_slimeball
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"nazuchi_feather"}] run function lemobato:buy_up/buy/nazuchi_feather
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"seto_teleport_set"}] run function lemobato:buy_up/buy/seto_teleport_set

#8
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"fire_crystal_re"}] run function lemobato:buy_up/up/item/fire_crystal_re
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"ice_crystal"}] run function lemobato:buy_up/up/item/ice_crystal
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"meteo_crystal"}] run function lemobato:buy_up/up/item/meteo_crystal

#9
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"lightning_crystal_re"}] run function lemobato:buy_up/up/item/lightning_crystal_re
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"wind_crystal_re"}] run function lemobato:buy_up/up/item/wind_crystal_re

#10
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"otakun_slimeball_re"}] run function lemobato:buy_up/up/item/otakun_slimeball_re
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"nazuchi_feather_re"}] run function lemobato:buy_up/up/item/nazuchi_feather_re
execute if items entity @s player.cursor *[custom_data={lemobato_shopID:"seto_teleport_set_re"}] run function lemobato:buy_up/up/item/seto_teleport_set_re