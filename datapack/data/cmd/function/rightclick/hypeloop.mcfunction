scoreboard players remove @s steps 1
execute as @s at @s if block ~ ~ ~ air run tp @s ^ ^ ^0.5
execute at @s[scores={steps=1..}] if block ~ ~ ~ air run function cmd:rightclick/hypeloop
execute at @s[scores={steps=1..}] unless block ~ ~ ~ air run function cmd:rightclick/explode
execute at @s[scores={steps=..0}] run function cmd:rightclick/explode
