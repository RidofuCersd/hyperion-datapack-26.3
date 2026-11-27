execute unless data entity @s Thrower store result score @s tk_age run data get entity @s Age
execute unless data entity @s Thrower if score @s tk_age matches ..15 run function cmd:telekinesis/route_item
