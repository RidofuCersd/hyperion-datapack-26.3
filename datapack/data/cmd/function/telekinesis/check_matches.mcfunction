scoreboard players set #slot_num tk_check -1
execute store result score #slot_num tk_check run data get storage cmd:tk matches[0].Slot
execute if score #slot_num tk_check matches 0..35 unless data storage cmd:tk matches[0].components store result score #slot_cnt tk_check run data get storage cmd:tk matches[0].count
execute if score #slot_num tk_check matches 0..35 unless data storage cmd:tk matches[0].components if score #slot_cnt tk_check <= #max_existing tk_check run scoreboard players set #can_stack tk_check 1
data remove storage cmd:tk matches[0]
execute if score #can_stack tk_check matches 0 if data storage cmd:tk matches[0] run function cmd:telekinesis/check_matches
