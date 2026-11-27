scoreboard players set #max_stack tk_check 0
execute if items entity @s contents #cmd:tk_stack64 run scoreboard players set #max_stack tk_check 64
execute if items entity @s contents #cmd:tk_stack16 run scoreboard players set #max_stack tk_check 16
execute if score #max_stack tk_check matches 16.. run function cmd:telekinesis/try_stack_match
