#TAG SYSTEM |
#           V

#Take Tag
tag @e[type=#minecraft:boat] add Aura






#SPAWN SYSTEMS  |
#               V

#Strength System
execute unless entity @e[type=salmon,tag=Rotate] at @e[type=#minecraft:boat,tag=Aura,name=Strength] run summon minecraft:salmon ~ ~ ~ {NoAI:true,Tags:[Rotate],active_effects:[{id:"minecraft:invisibility",duration:400,show_particles:false,amplifier:255}]}
    execute as @e[type=minecraft:salmon,tag=Rotate] run kill @e[type=#minecraft:boat,tag=Aura,name=Strength]
        execute as @a run data merge entity @n[type=minecraft:salmon] {Invulnerable:true}
            effect give @e[type=minecraft:salmon,tag=Rotate] minecraft:resistance infinite 255 true

#Heal System
execute unless entity @e[type=cod,tag=Rotate] at @e[type=#minecraft:boat,tag=Aura,name=Heal] run summon minecraft:cod ~ ~ ~ {NoAI:true,Tags:[Rotate],active_effects:[{id:"minecraft:invisibility",duration:400,show_particles:false,amplifier:255}]}
    execute as @e[type=minecraft:cod,tag=Rotate] run kill @e[type=#minecraft:boat,tag=Aura,name=Heal]
        execute as @a run data merge entity @n[type=cod] {Invulnerable:true}
            effect give @e[type=minecraft:cod,tag=Rotate] minecraft:resistance infinite 255 true

#Speed System
execute unless entity @e[type=tropical_fish,tag=Rotate] at @e[type=#minecraft:boat,tag=Aura,name=Speed] run summon minecraft:tropical_fish ~ ~ ~ {NoAI:true,Tags:[Rotate],active_effects:[{id:"minecraft:invisibility",duration:400,show_particles:false,amplifier:255}]}
    execute as @e[type=minecraft:tropical_fish,tag=Rotate] run kill @e[type=#minecraft:boat,tag=Aura,name=Speed]
        execute as @a run data merge entity @n[type=minecraft:tropical_fish] {Invulnerable:true}
            effect give @e[type=minecraft:tropical_fish,tag=Rotate] minecraft:resistance infinite 255 true






#TIMER SYSTEMS  |
#               V

#Timer system Heal
kill @e[type=cod,scores={timer=303}]
scoreboard players add @e[type=cod,tag=Rotate] timer 1
tp @e[type=cod,scores={timer=300}] ^ ^-20 ^

#Timer System Strength
kill @e[type=minecraft:salmon,scores={timer=303}]
scoreboard players add @e[type=minecraft:salmon,tag=Rotate] timer 1
tp @e[type=minecraft:salmon,scores={timer=300}] ^ ^-20 ^

#Timer System Speed
kill @e[type=minecraft:tropical_fish,scores={timer=303}]
scoreboard players add @e[type=minecraft:tropical_fish,tag=Rotate] timer 1
tp @e[type=minecraft:tropical_fish,scores={timer=300}] ^ ^-20 ^

#Ticks effects
scoreboard players add #system effecttimer 1

execute if score #system effecttimer matches 15.. run function space_totems:effects
execute if score #system effecttimer matches 15.. run scoreboard players set #system timer 0






#TARGETING SYSTEM   |
#                   V

#Target Name Speed
execute as @a if data entity @s SelectedItem{id:"minecraft:acacia_boat",tag:{display:{Name:'{"text":"Speed"}'}}} run tag @s add holdingSpeedBoat
    execute as @a[tag=holdingSpeedBoat] at @s run execute as @e[type=minecraft:acacia_boat,nbt={Type:"acacia"},sort=nearest,limit=1,distance=..3] unless data entity @s CustomName run data modify entity @s CustomName set value '"Speed"'
        tag @a remove holdingSpeedBoat

#Target Name Strength
execute as @a if data entity @s SelectedItem{id:"minecraft:acacia_boat",tag:{display:{Name:'{"text":"Strength"}'}}} run tag @s add holdingStrengthBoat
    execute as @a[tag=holdingStrengthBoat] at @s run execute as @e[type=minecraft:acacia_boat,nbt={Type:"acacia"},sort=nearest,limit=1,distance=..3] unless data entity @s CustomName run data modify entity @s CustomName set value '"Strength"'
        tag @a remove holdingStrengthBoat

#Target Name Heal
execute as @a if data entity @s SelectedItem{id:"minecraft:acacia_boat",tag:{display:{Name:'{"text":"Heal"}'}}} run tag @s add holdingHealBoat
    execute as @a[tag=holdingHealBoat] at @s run execute as @e[type=minecraft:acacia_boat,nbt={Type:"acacia"},sort=nearest,limit=1,distance=..3] unless data entity @s CustomName run data modify entity @s CustomName set value '"Heal"'
        tag @a remove holdingHealBoat




#ROTATING SYSTEM    |
#                   V

#Rotate Salmon
execute at @e[type=minecraft:salmon,tag=Rotate] run tp @e[type=minecraft:salmon,tag=Rotate] ~ ~ ~ ~2.1 ~

#Rotate Cod
execute at @e[type=cod,tag=Rotate] run tp @e[type=cod,tag=Rotate] ~ ~ ~ ~27 ~

#Rotate Tropical
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run tp @e[type=minecraft:tropical_fish,tag=Rotate] ~ ~ ~ ~3.7 ~




#PARTICLE SYSTEM    |
#                   V

#Heal Particles
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection ^ ^0.2 ^3.5
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection ^ ^0.2 ^-3.5
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection ^3.5 ^0.2 ^
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection ^-3.5 ^0.2 ^
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection_ominous ^2.5 ^0.2 ^2.5
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection_ominous ^2.5 ^0.2 ^-2.5
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection_ominous ^-2.5 ^0.2 ^2.5
execute at @e[type=cod,tag=Rotate] run particle minecraft:trial_spawner_detection_ominous ^-2.5 ^0.2 ^-2.5

#Strength Particles
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:raid_omen ^ ^0.2 ^3.5
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:raid_omen ^ ^0.2 ^-3.5
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:raid_omen ^3.5 ^0.2 ^
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:raid_omen ^-3.5 ^0.2 ^
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:trial_omen ^2.5 ^0.2 ^2.5
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:trial_omen ^2.5 ^0.2 ^-2.5
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:trial_omen ^-2.5 ^0.2 ^2.5
execute at @e[type=minecraft:salmon,tag=Rotate] run particle minecraft:trial_omen ^-2.5 ^0.2 ^-2.5

#Speed Particles
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[0.0,1,1],scale:2} ^ ^0.2 ^5.5
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[0.0,1,1],scale:2} ^ ^0.2 ^-5.5
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[0.0,1,1],scale:2} ^5.5 ^0.2 ^
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[0.0,1,1],scale:2} ^-5.5 ^0.2 ^
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[1,1,1],scale:2} ^4 ^0.2 ^4
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[1,1,1],scale:2} ^-4 ^0.2 ^-4
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[1,1,1],scale:2} ^4 ^0.2 ^-4
execute at @e[type=minecraft:tropical_fish,tag=Rotate] run particle dust{color:[1,1,1],scale:2} ^-4 ^0.2 ^4
