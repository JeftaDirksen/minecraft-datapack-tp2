execute if entity @a[tag=tpa-source] run tellraw @s ["",{text:"Another teleport is already in progress, try again later",color:"red"}]
execute if entity @a[tag=tpa-source] run function tp:sound-cancel
execute unless entity @a[tag=tpa-source] run function tp:tpa2
