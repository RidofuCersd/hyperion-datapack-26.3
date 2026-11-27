data modify entity @s PickupDelay set value 0s
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
tag @s add tk_target
execute as @a[gamemode=!spectator] if score @s tk_id = #cur_id tk_id run tp @e[type=minecraft:item,tag=tk_target,limit=1] @s
tag @s remove tk_target
tag @s add tk_done
scoreboard players remove #empty_slots tk_check 1
