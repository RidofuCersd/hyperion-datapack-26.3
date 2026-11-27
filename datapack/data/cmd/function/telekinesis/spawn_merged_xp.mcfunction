summon minecraft:experience_orb ~ ~0.2 ~ {Count:1,Value:1s,Tags:["tk_xp_orb","tk_xp_new"]}
execute if score #xp_total tk_check matches ..30000 store result entity @e[type=minecraft:experience_orb,tag=tk_xp_new,limit=1] Value short 1 run scoreboard players get #xp_total tk_check
execute if score #xp_total tk_check matches 30001.. run data modify entity @e[type=minecraft:experience_orb,tag=tk_xp_new,limit=1] Value set value 30000s
scoreboard players operation @e[type=minecraft:experience_orb,tag=tk_xp_new,limit=1] tk_id = @s tk_id
tag @e[type=minecraft:experience_orb,tag=tk_xp_new,limit=1] remove tk_xp_new
scoreboard players remove #xp_total tk_check 30000
execute if score #xp_total tk_check matches 1.. run function cmd:telekinesis/spawn_merged_xp
