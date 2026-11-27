execute unless score @s tk_id matches 1.. run scoreboard players add #next_id tk_id 1
execute unless score @s tk_id matches 1.. run scoreboard players operation @s tk_id = #next_id tk_id
execute at @e[tag=hyperay,limit=1,sort=nearest] run summon minecraft:marker ~ ~ ~ {Tags:["tk_zone","tk_new"]}
scoreboard players operation @e[type=minecraft:marker,tag=tk_new] tk_id = @s tk_id
scoreboard players set @e[type=minecraft:marker,tag=tk_new] tk_timer 50
execute if score #hit_dragon hyp matches 1 run scoreboard players set @e[type=minecraft:marker,tag=tk_new] tk_timer 260
tag @e[type=minecraft:marker,tag=tk_new] remove tk_new
