# Holds the digs of offline players. The DigAll plugin keeps it up to date.
scoreboard objectives add dig-helper dummy
scoreboard players add #off_all dig-helper 0
scoreboard players add #off_pickaxe dig-helper 0
scoreboard players add #off_axe dig-helper 0
scoreboard players add #off_shovel dig-helper 0
scoreboard players add #off_hoe dig-helper 0
scoreboard players add #off_shears dig-helper 0

# Shows Total in gold on the sidebar.
team add diggytotal
team modify diggytotal color gold
team join diggytotal Total
