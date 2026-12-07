# aendir-sit

Sit on benches and chairs around the map with ox_target. A three-seat bench seats three people, a two-seat bench two, and every chair one.

[Türkçe](README.tr.md)

## Features

- Look at a bench or chair with ox_target and choose "Sit down"
- The number of seats on a bench is worked out from the size of the model, so you don't have to list them one by one
- You take the free seat closest to you. Seats are synced through the server, so two people can never sit in the same spot
- Press X to stand up
- Per-model overrides for seat count, height, depth and facing in `config.lua`
- Languages: English, Türkçe, Deutsch, Italiano, Русский, العربية, हिन्दी

## Requirements

- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)

## Installation

```
ensure aendir-sit
```

Add more models to `Config.Benches` or `Config.Chairs`. If someone sits too high, too low or the wrong way round on a model, add it to `Config.Overrides`:

```lua
Config.Overrides = {
    ['prop_bench_05'] = { seats = 3, height = 0.45, forward = 0.1, heading = 180.0 },
}
```

## License

MIT
