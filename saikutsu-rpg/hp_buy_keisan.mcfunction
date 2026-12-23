# 【抜粋】HP強化の価格計算。現在の最大HPに応じて価格が上がるようにし、すぐに最強にならない調整をしている。
# 元ファイル: data/rpg/function/shop/hp/hp_buy_keisan.mcfunction


scoreboard players set $max_health rpg_price 50
execute positioned -707 6 318 as @p[distance=..7] run scoreboard players operation $max_health rpg_price *= @s rpg_max_health
scoreboard players remove $max_health rpg_price 400
