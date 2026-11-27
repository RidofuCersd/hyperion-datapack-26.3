effect give @a[tag=hype_caster,limit=1] minecraft:resistance 5 2
effect give @a[tag=hype_caster,limit=1] minecraft:absorption 5 2
effect give @a[tag=hype_caster,limit=1] minecraft:instant_health 1 1
#playsound minecraft:entity.generic.explode master @a ~ ~ ~
#playsound minecraft:entity.enderman.teleport master @a
execute if entity @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run scoreboard players set #hit_dragon hyp 1
execute as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all,nbt={DeathTime:0s}] at @s run playsound minecraft:entity.arrow.hit_player master @a
execute if score #fire hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all] run data merge entity @s {Fire:80s}
execute if score #fire hyp matches 2.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_all] run data merge entity @s {Fire:160s}
# Undead mobs: base 64 damage + Smite bonus (10 per level, up to 50 at Smite V)
execute if score #smite hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 64 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #smite hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 74 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #smite hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 84 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #smite hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 94 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #smite hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 104 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #smite hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_undead] run damage @s 114 minecraft:player_attack by @a[tag=hype_caster,limit=1]
# Ender Dragon: Sharpness scaling with player_explosion
execute if score #sharp hyp matches 0 as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 96 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 108 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 120 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 144 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 168 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. as @e[distance=..10,tag=!immune,type=minecraft:ender_dragon] run damage @s 192 minecraft:player_explosion by @a[tag=hype_caster,limit=1]
# Non-arthropod normal mobs: Sharpness scaling
execute if score #sharp hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 96 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 108 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 120 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 144 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 168 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=!minecraft:ender_dragon,type=!#cmd:hyperion_arthropod] run damage @s 192 minecraft:player_attack by @a[tag=hype_caster,limit=1]
# Arthropod mobs (Spider, Cave Spider, Endermite, Silverfish): Sharpness + Bane of Arthropods (10 per level, up to 50 at BoA V)
execute if score #sharp hyp matches 0 if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 96 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 0 if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 106 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 0 if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 116 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 0 if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 126 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 0 if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 136 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 0 if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 146 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 108 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 118 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 128 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 138 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 148 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 1 if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 158 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 120 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 130 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 140 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 150 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 160 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 2 if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 170 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 144 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 154 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 164 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 174 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 184 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 3 if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 194 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 168 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 178 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 188 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 198 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 208 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 4 if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 218 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 0 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 192 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 1 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 202 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 2 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 212 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 3 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 222 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 4 as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 232 minecraft:player_attack by @a[tag=hype_caster,limit=1]
execute if score #sharp hyp matches 5.. if score #boa hyp matches 5.. as @e[distance=..10,tag=!immune,type=#cmd:hyperion_normal,type=#cmd:hyperion_arthropod] run damage @s 242 minecraft:player_attack by @a[tag=hype_caster,limit=1]
