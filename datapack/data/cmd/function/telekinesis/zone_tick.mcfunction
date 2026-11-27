scoreboard players operation #cur_id tk_id = @s tk_id
scoreboard players set #caster_ok tk_check 0
scoreboard players set #empty_slots tk_check 0
scoreboard players set #stack_pulled tk_check 0
scoreboard players set #xp_total tk_check 0
execute as @a[gamemode=!spectator] if score @s tk_id = #cur_id tk_id run function cmd:telekinesis/count_empty
execute if score #caster_ok tk_check matches 1 as @e[type=minecraft:item,distance=..16,tag=!tk_done] run function cmd:telekinesis/pull_item
execute if score #caster_ok tk_check matches 1 as @e[type=minecraft:experience_orb,distance=..16,tag=!tk_xp_orb] run function cmd:telekinesis/collect_xp
execute if score #caster_ok tk_check matches 1 if score #xp_total tk_check matches 1.. as @a[gamemode=!spectator] if score @s tk_id = #cur_id tk_id at @s run function cmd:telekinesis/spawn_merged_xp
scoreboard players remove @s tk_timer 1
kill @s[scores={tk_timer=..0}]
