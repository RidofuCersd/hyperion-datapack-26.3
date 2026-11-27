execute store result score #item_cnt tk_check run data get entity @s Item.count
scoreboard players operation #max_existing tk_check = #max_stack tk_check
scoreboard players operation #max_existing tk_check -= #item_cnt tk_check
data modify storage cmd:tk item_id set from entity @s Item.id
scoreboard players set #can_stack tk_check 0
execute as @a[gamemode=!spectator] if score @s tk_id = #cur_id tk_id run function cmd:telekinesis/find_stack with storage cmd:tk
execute if score #can_stack tk_check matches 1 run function cmd:telekinesis/deliver_stack
