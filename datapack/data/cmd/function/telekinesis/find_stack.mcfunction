data modify storage cmd:tk matches set value []
$data modify storage cmd:tk matches append from entity @s Inventory[{id:"$(item_id)"}]
execute if data storage cmd:tk matches[0] run function cmd:telekinesis/check_matches
