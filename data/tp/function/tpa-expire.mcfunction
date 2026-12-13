tellraw @a[tag=tpa-source] ["",{text:"Teleport request has expired",color:"red"}]
tellraw @a[tag=tpa-target] ["",{text:"Teleport request has expired",color:"red"}]
execute as @a[tag=tpa-source] run function tp:sound-cancel
execute as @a[tag=tpa-target] run function tp:sound-cancel
tag @a remove tpa-source
tag @a remove tpa-target
scoreboard players reset * tpa-accept
scoreboard players reset * tpa-cancel
