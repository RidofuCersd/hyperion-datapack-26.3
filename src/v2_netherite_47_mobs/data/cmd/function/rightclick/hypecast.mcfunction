tellraw @p [{"text":"Wither Impact", "color":"gold"}]
kill @e[type=area_effect_cloud,tag=hyperay]
scoreboard players set @e[type=area_effect_cloud,tag=hyperay] steps 20
summon area_effect_cloud ~ ~ ~ {Duration:1,Tags:[hyperay]}
tp @e[tag=hyperay,limit=1,sort=nearest] @s
tp @e[tag=hyperay,limit=1,sort=nearest] ~ ~1.5 ~
scoreboard players set @e[type=minecraft:area_effect_cloud,tag=hyperay] steps 20
execute as @e[tag=hyperay,limit=1,sort=nearest] at @s run function cmd:rightclick/hypeloop
execute as @e[tag=hyperay,limit=1,sort=nearest] at @s run tp @p ^ ^-0.10 ^-1
