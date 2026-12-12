schedule function tp:triggers 5

# Show
scoreboard players enable @a tp-show
execute as @a[scores={tp-show=1..}] run function tp:show
scoreboard players reset @a[scores={tp-show=1..}] tp-show

# TPA trigger
scoreboard players enable @a tpa
scoreboard players add @a tpa 0
execute as @a[scores={tpa=1}] run function tp:tpa-init
execute as @a[scores={tpa=2..}] run function tp:tpa
scoreboard players reset @a[scores={tpa=1..}] tpa

# TPA-accept trigger
execute as @a[scores={tpa-accept=1..}] run function tp:tpa-accept
scoreboard players reset @a[scores={tpa-accept=1..}] tpa-accept

# TPA-cancel trigger
execute as @a[scores={tpa-cancel=1..}] run function tp:tpa-cancel
scoreboard players reset @a[scores={tpa-cancel=1..}] tpa-cancel

# SetHome
scoreboard players enable @a tp-sethome
execute as @a[scores={tp-sethome=1..}] run function tp:sethome
scoreboard players reset @a[scores={tp-sethome=1..}] tp-sethome

# Set POI
scoreboard players enable @a tp-setpoi
execute as @a[scores={tp-setpoi=1..}] run function tp:setpoi
scoreboard players reset @a[scores={tp-setpoi=1..}] tp-setpoi

# POI trigger
scoreboard players enable @a tp-poi
scoreboard players add @a[scores={tp-poi=1..}] tp-poi-set 0
execute as @a[scores={tp-poi=1..,tp-poi-set=1,tp-cooldown=1..}] run tellraw @s ["",{text:"Can't do that just yet, wait ",color:"red"},{score:{name:"@s",objective:"tp-cooldown"},color:"red"},{text:" sec.",color:"red"}]
tellraw @a[scores={tp-poi=1..,tp-poi-set=0}] ["",{text:"No POI set",color:"red"}]
execute as @a[scores={tp-poi=1..,tp-poi-set=1,tp-cooldown=0}] run function tp:poi
scoreboard players reset @a[scores={tp-poi=1..}] tp-poi

# Home trigger
scoreboard players enable @a tp-home
scoreboard players add @a[scores={tp-home=1..}] tp-home-set 0
execute as @a[scores={tp-home=1..,tp-home-set=1,tp-cooldown=1..}] run tellraw @s ["",{text:"Can't do that just yet, wait ",color:"red"},{score:{name:"@s",objective:"tp-cooldown"},color:"red"},{text:" sec.",color:"red"}]
tellraw @a[scores={tp-home=1..,tp-home-set=0}] ["",{text:"No home set",color:"red"}]
execute as @a[scores={tp-home=1..,tp-home-set=1,tp-cooldown=0}] run function tp:home
scoreboard players reset @a[scores={tp-home=1..}] tp-home

# Back trigger
scoreboard players enable @a tp-back
scoreboard players add @a[scores={tp-back=1..}] tp-back-set 0
execute as @a[scores={tp-back=1..,tp-back-set=1,tp-cooldown=1..}] run tellraw @s ["",{text:"Can't do that just yet, wait ",color:"red"},{score:{name:"@s",objective:"tp-cooldown"},color:"red"},{text:" sec.",color:"red"}]
tellraw @a[scores={tp-back=1..,tp-back-set=0}] ["",{text:"Nowhere to go back to",color:"red"}]
execute as @a[scores={tp-back=1..,tp-back-set=1,tp-cooldown=0}] run function tp:back
scoreboard players reset @a[scores={tp-back=1..}] tp-back

# Spawn trigger
scoreboard players enable @a tp-spawn
execute as @a[scores={tp-spawn=1..,tp-cooldown=1..}] run tellraw @s ["",{text:"Can't do that just yet, wait ",color:"red"},{score:{name:"@s",objective:"tp-cooldown"},color:"red"},{text:" sec.",color:"red"}]
execute as @a[scores={tp-spawn=1..,tp-cooldown=0}] run function tp:spawn
scoreboard players reset @a[scores={tp-spawn=1..}] tp-spawn

# Random trigger
scoreboard players enable @a tp-random
execute as @a[scores={tp-random=1..,tp-cooldown=1..}] run tellraw @s ["",{text:"Can't do that just yet, wait ",color:"red"},{score:{name:"@s",objective:"tp-cooldown"},color:"red"},{text:" sec.",color:"red"}]
execute as @a[scores={tp-random=1..,tp-cooldown=0}] run function tp:random
scoreboard players reset @a[scores={tp-random=1..}] tp-random
