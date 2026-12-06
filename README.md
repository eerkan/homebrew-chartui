# eerkan/chartui

A [Homebrew](https://brew.sh) tap for [chartui](https://github.com/eerkan/chartui): live Binance
USDT-M futures charts, indicators, order book, alerts, a backtester and paper trading, in the
terminal.

## Install

```sh
brew install eerkan/chartui/chartui
```

Homebrew taps this repository, trusts that one formula and builds the binary with `cargo`. The
build needs the `rust` formula and what it depends on, so the first installation takes a while and
needs about two gigabytes of disk space.

To remove it:

```sh
brew uninstall chartui
```

## Documentation

`chartui --help` lists the options; [the project's README](https://github.com/eerkan/chartui)
describes the keys, the commands and the settings.

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
