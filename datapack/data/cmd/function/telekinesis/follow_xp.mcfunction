scoreboard players operation #orb_id tk_id = @s tk_id
data modify entity @s Motion set value [0.0d,0.0d,0.0d]
tag @s add tk_target
execute as @a[gamemode=!spectator] if score @s tk_id = #orb_id tk_id run tp @e[type=minecraft:experience_orb,tag=tk_target,limit=1] @s
tag @s remove tk_target
