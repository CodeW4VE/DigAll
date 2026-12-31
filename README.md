# DigAll

[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

An [MCDReforged](https://github.com/MCDReforged/MCDReforged) plugin that adds a grand total to
[DiggyScoreboard](https://github.com/Fallen-Breath/DiggyScoreboard). It counts every block mined on the
server, including players who are offline, and leaves bots out.

![A player mines and Total goes up with every block. The player leaves and Total stays the same](docs/img/digall.gif)

*Total goes up while Hobbithole digs, and does not drop when they leave.*

DiggyScoreboard counts tool uses, about one per block mined, for the players who are online.
DigAll adds what everybody else has mined:

```
Total = digs of offline players + digs of online players (without bots)
```

## Installation

Requires MCDReforged 2.1.0 or newer, with RCON enabled.

1. Install the [DiggyScoreboard](https://github.com/Fallen-Breath/DiggyScoreboard) datapack and run `/function diggy:install`.
2. Put `DigAll-Total-v4.2.2.zip` from the release in `world/datapacks/` (or copy [`datapack`](datapack) to `world/datapacks/dig_all`) and run `/reload`. It draws the Total line. It is made for Minecraft 1.21 and 1.21.1.
3. Install [StatsHelper](https://github.com/CodeW4VE/StatsHelper), which DigAll uses to know the name of each player.
4. Put DigAll in the MCDReforged `plugins` folder.
5. Run `!!dig-all` to show the scoreboard on the sidebar.

Bots are the members of the team `zBots`. To use another team, change it in the plugin config and in
`datapack/data/dig_all/function/total.mcfunction`.

## Commands

```
!!dig-all                         # show the scoreboard on the sidebar
!!dig-all status                  # show the totals
!!dig-all reseed                  # rebuild the offline baseline from the stats files
!!MCDR plugin reload dig_all
```

## Configuration

`config/dig_all/config.json` (generated on first run). Key fields:

- `bot_team`: Carpet bot team to exclude (e.g. `zBots`).
- `aliases`: manual UUID -> name for players whose name history was wiped. The shipped
  example is the author's own account (`TVTvirus`); replace it with your own.
- `reseed_interval_minutes`: periodic self-heal from the stats files (default `30`; `0` = only
  on start + manual reseed). The offline baseline is kept incrementally by join/leave events, which
  get missed or duplicated on crashes, timeouts, restarts and reloads; the periodic reseed rebuilds
  it from the stats (which never drift) so the Total does not slowly wander off.

> Too many RCON requests from outside can drop MCDR's internal RCON connection (`!!dig-all` then says
> "RCON not available"). A server restart fixes it: MCDR reconnects and reseeds on boot.

## How it works

On start, and every 30 minutes, DigAll reads the vanilla statistics (`world/stats/*.json`), adds up the
uses of pickaxes, axes, shovels, hoes and shears of each offline player, and writes the result over RCON.
In between, it moves each player from one side of the sum to the other when they join or leave.

- **Overflow.** A bot can dig enough to overflow a scoreboard value and make the total negative. Values
  over one billion are ignored, and so is the bot team.
- **Renamed players.** Statistics are stored by UUID. DigAll uses the names StatsHelper has for them, and
  the `aliases` table for players who cleared their name history.

## Credits

- **[DiggyScoreboard](https://github.com/Fallen-Breath/DiggyScoreboard)**: Fallen_Breath (the base datapack this builds on).
- **[StatsHelper](https://github.com/TISUnion/StatsHelper)**: TISUnion (UUID -> name mapping).
- **UUID / rename de-duplication fix** in StatsHelper, by [KarlaPrz02](https://github.com/KarlaPrz02) (Katherina).
- **Total layer, offline baseline & integration**: TVTvirus ([MineWave](https://discord.gg/keyy8As)).

## License

[MIT](LICENSE)
