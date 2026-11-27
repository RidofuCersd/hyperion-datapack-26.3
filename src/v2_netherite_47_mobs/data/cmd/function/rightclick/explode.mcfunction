effect give @p minecraft:resistance 5 2
effect give @p minecraft:absorption 5 2
effect give @p minecraft:instant_health 1 1
playsound minecraft:entity.generic.explode master @a ~ ~ ~
playsound minecraft:entity.enderman.teleport master @a
effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 4
effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] instant_health 1 4
execute if score #sharp hyp matches 1 run effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 1
execute if score #sharp hyp matches 2 run effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 2
execute if score #sharp hyp matches 3 run effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 3
execute if score #sharp hyp matches 4 run effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 4
execute if score #sharp hyp matches 5 run effect give @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal] instant_damage 1 5
execute if score #fire hyp matches 1 run execute as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all] run data merge entity @s {Fire:80s}
execute if score #fire hyp matches 2 run execute as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all] run data merge entity @s {Fire:160s}
execute as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all] at @s run playsound minecraft:entity.arrow.hit_player master @a
