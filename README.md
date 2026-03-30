# homebrew-saturn

Homebrew tap for Sega Saturn development tools.

## Install

```bash
brew tap jfsantos/saturn
brew install sh2eb-elf-gcc
```

## Available Formulae

| Formula | Description |
|---------|-------------|
| `sh2eb-elf-gcc` | GCC 14.2.0 cross-compiler for Sega Saturn (SH2, big-endian, C++23) |

## Usage

```bash
sh2eb-elf-gcc --version
sh2eb-elf-g++ -std=c++23 -m2 -c myfile.cxx
```

Compatible with [SaturnRingLib](https://github.com/ReyeMe/SaturnRingLib).
