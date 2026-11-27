scoreboard players remove @s steps 1
execute as @s at @s if block ~ ~ ~ air run tp @s ^ ^ ^0.5
execute at @s[scores={steps=1..}] if block ~ ~ ~ air run function cmd:rightclick/hypeloop
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run effect give @p minecraft:resistance 5 2
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run effect give @p minecraft:absorption 5 2
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run effect give @p minecraft:instant_health 1 1
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run playsound minecraft:entity.generic.explode master @a ~ ~ ~
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run playsound minecraft:entity.enderman.teleport master @a
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run effect give @e[distance=..10,tag=!immune,type=!#undeads] instant_damage 1 4
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run effect give @e[distance=..10,tag=!immune,type=#undeads] instant_health 1 4
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run execute at @e[distance=..10,tag=!immune,type=!#nonmobs] run playsound minecraft:entity.arrow.hit_player master @a
#execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run particle minecraft:explosion ~ ~1 ~ 0 0 0 7 5 normal

execute at @s[scores={steps=..0}] run effect give @p minecraft:resistance 5 2
execute at @s[scores={steps=..0}] run effect give @p minecraft:absorption 5 2
execute at @s[scores={steps=..0}] run effect give @p minecraft:instant_health 1 1
execute at @s[scores={steps=..0}] run execute at @p run playsound minecraft:entity.generic.explode master @a ~ ~ ~
execute at @s[scores={steps=..0}] run execute at @p run playsound minecraft:entity.enderman.teleport master @a
execute at @s[scores={steps=..0}] run effect give @e[distance=..10,tag=!immune,type=!#undeads] instant_damage 1 4
execute at @s[scores={steps=..0}] run effect give @e[distance=..10,tag=!immune,type=#undeads] instant_health 1 4
execute at @s[scores={steps=..0}] run execute at @e[distance=..10,tag=!immune,type=!#nonmobs] run playsound minecraft:entity.arrow.hit_player master @a
#execute at @s[scores={steps=..0}] run particle minecraft:explosion ~ ~1 ~ 0 0 0 7 5 normal