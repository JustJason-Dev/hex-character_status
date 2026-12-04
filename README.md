# Character Status — Standalone FiveM Resource

A framework-free character status resource using **ox_target**. Players set a short status with `/setstatus`; other players use the ox_target interaction on them to read it.

## Dependencies

- `ox_target`
- `ox_lib` only if required by your own ox_target installation/configuration; this resource does not call ox_lib directly.

## Installation

1. Ensure `ox_target` is installed and started by your server.
2. Extract `character_status` into your server's `resources` directory.
3. Add these lines to `server.cfg` in this order:

```cfg
ensure ox_target
ensure character_status
```

4. Restart the server or run `refresh` and `ensure character_status`.

## Player commands and interactions

- `/setstatus` — open the status editor and save a message (up to 180 characters).
- `/clearstatus` — remove your status.
- Target another player with ox_target and select **Read Character Status** — view their status.
- Press Backspace or Escape to dismiss the read-status panel.

## Configuration

Edit `config.lua`:
- `Config.InteractionDistance`: maximum target/read distance in meters.
- `Config.MaxStatusLength`: maximum status length.

## Notes

- No ESX or QBCore dependency.
- Uses ox_target's global player target option; there is no E-key interaction, camera raycast, or custom target prompt.
- Statuses are server-authoritative and available to read by any nearby player.
- Statuses are session-based and are cleared when a player disconnects or the server resource restarts. Persistent storage requires a database or another persistence layer.
- The character name displayed is the FiveM player name (`GetPlayerName`). If your server uses a character identity system, this can be adapted to display the in-city character name instead.
