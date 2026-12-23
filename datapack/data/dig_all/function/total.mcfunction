# Total = digs of offline players + digs of the players online, bots excluded.
# If your bots are not in the team zBots, change it here and in bot_team of the plugin config.
scoreboard players operation Total dig-all = #off_all dig-helper
scoreboard players operation Total dig-pickaxe = #off_pickaxe dig-helper
scoreboard players operation Total dig-axe = #off_axe dig-helper
scoreboard players operation Total dig-shovel = #off_shovel dig-helper
scoreboard players operation Total dig-hoe = #off_hoe dig-helper
scoreboard players operation Total dig-shears = #off_shears dig-helper
execute as @a[team=!zBots] run scoreboard players operation Total dig-all += @s dig-all
execute as @a[team=!zBots] run scoreboard players operation Total dig-pickaxe += @s dig-pickaxe
execute as @a[team=!zBots] run scoreboard players operation Total dig-axe += @s dig-axe
execute as @a[team=!zBots] run scoreboard players operation Total dig-shovel += @s dig-shovel
execute as @a[team=!zBots] run scoreboard players operation Total dig-hoe += @s dig-hoe
execute as @a[team=!zBots] run scoreboard players operation Total dig-shears += @s dig-shears
