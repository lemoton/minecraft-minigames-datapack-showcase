# 【抜粋】ショップの各画面表示。lemobato_shop 変数が開いている画面IDで、その値に応じてチェスト内の表示アイテムを切り替える。
# 元ファイル: data/lemobato/function/shop/shop_set.mcfunction

execute as @a[tag=lemobato_player,tag=aliver] at @s unless entity @n[type=chest_minecart,tag=lemobato_shop,distance=..5] run scoreboard players set @s lemobato_shop 0

execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.0 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.1 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.2 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.3 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.4 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.5 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.6 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.7 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.8 loot lemobato:shop/lime

execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.18 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.19 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.20 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.21 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.22 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.23 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.24 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.25 loot lemobato:shop/lime
execute as @a[tag=lemobato_player,tag=aliver] at @s as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.26 loot lemobato:shop/lime

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.11 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/craft
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/upgrade
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.14 loot lemobato:shop/support
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/support_upgrade
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 0 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/weapon_buy/wooden_sword
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/weapon_buy/wooden_axe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/weapon_buy/wooden_hoe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.13 loot lemobato:shop/weapon_buy/crossbow
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.14 loot lemobato:shop/weapon_buy/arrow
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.15 loot lemobato:shop/weapon_buy/leather_chestplate
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 1 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/weapon_up/iron_sword
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/weapon_up/iron_axe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/weapon_up/iron_hoe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.13 loot lemobato:shop/weapon_up/iron_chestplate
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 2 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/weapon_up/diamond_sword
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/weapon_up/diamond_hoe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/weapon_up/diamond_axe
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.14 loot lemobato:shop/weapon_up/diamond_chestplate
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.13 loot lemobato:shop/weapon_up/crossbow_quick
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 3 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/weapon_up/iron_sword_fire
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/weapon_up/iron_axe_speed
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/weapon_up/iron_hoe_drain
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.13 loot lemobato:shop/weapon_up/iron_chestplate_boudan
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 4 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_up/armor_amulet_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_up/power_amulet_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/support_up/speed_amulet_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 5 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_buy/fire_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_buy/water_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/support_buy/lightning_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.13 loot lemobato:shop/support_buy/wind_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 6 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_buy/otakun_slimeball
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_buy/nazuchi_feather
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/support_buy/seto_teleport_set
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 7 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_up/fire_crystal_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_up/ice_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/support_up/meteo_crystal
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 8 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_up/lightning_crystal_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_up/wind_crystal_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.12 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 9 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air

execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.9 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.10 loot lemobato:shop/support_up/otakun_slimeball_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.11 loot lemobato:shop/support_up/nazuchi_feather_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.12 loot lemobato:shop/support_up/seto_teleport_set_re
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.13 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.14 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.15 with air
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run loot replace entity @s container.16 loot lemobato:shop/red
execute as @a[tag=lemobato_player,tag=aliver] at @s if score @s lemobato_shop matches 10 as @n[type=chest_minecart,tag=lemobato_shop] run item replace entity @s container.17 with air