scoreboard players set #orb_val tk_check 0
scoreboard players set #orb_cnt tk_check 1
execute store result score #orb_val tk_check run data get entity @s Value
execute if data entity @s Count store result score #orb_cnt tk_check run data get entity @s Count
execute if score #orb_cnt tk_check matches ..0 run scoreboard players set #orb_cnt tk_check 1
execute if score #orb_val tk_check matches 1.. run scoreboard players operation #orb_val tk_check *= #orb_cnt tk_check
execute if score #orb_val tk_check matches 1.. run scoreboard players operation #xp_total tk_check += #orb_val tk_check
execute if score #orb_val tk_check matches 1.. run kill @s
execute if score #orb_val tk_check matches ..0 run function cmd:telekinesis/deliver_xp_fallback
