execute store result score @s tp-poi-x run data get entity @s Pos[0]
execute store result score @s tp-poi-y run data get entity @s Pos[1]
execute store result score @s tp-poi-z run data get entity @s Pos[2]
scoreboard players set @s[nbt={Dimension:"minecraft:overworld"}] tp-poi-d 0
scoreboard players set @s[nbt={Dimension:"minecraft:the_nether"}] tp-poi-d -1
scoreboard players set @s[nbt={Dimension:"minecraft:the_end"}] tp-poi-d 1
scoreboard players set @s tp-poi-set 1
tellraw @s ["",{text:"Your POI has been set",color:"green"}]
function tp:sound-confirm
