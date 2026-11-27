execute as @a[scores={hyperion=1..},nbt={SelectedItem:{id:"minecraft:carrot_on_a_stick",components:{"minecraft:custom_data":{HYPERION:1b}}}}] at @s run function cmd:rightclick/hypecast
scoreboard players reset @a[scores={hyperion=1..}] hyperion
