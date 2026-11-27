execute if score #empty_slots tk_check matches 1.. run return run function cmd:telekinesis/deliver_item
execute if score #stack_pulled tk_check matches 0 unless data entity @s Item.components run function cmd:telekinesis/try_stack
