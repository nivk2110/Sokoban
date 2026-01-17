# Assembly 8086 Sokoban

A Sokoban game written in 8086 Assembly, running on DOSBox.

## Prerequisites

- **DOSBox** must be installed and available in your system PATH.
- The `tasm` directory should contain `TASM.EXE` and `TLINK.EXE`.

## Build & Run

To build the project:

```batch
build.bat
```

This will compile `src/sokoban.asm` into `src/sokoban.exe`.

To run the game:

```batch
run.bat
```

## Controls

- **Arrow Keys**: Move the player
- **R**: Reset the current level
- **Q**: Quit to menu / Exit game
- **ESC**: Return to menu

## Structure

- `src/` - Source code
  - `sokoban.asm` - Main game file
  - `game/` - Game logic modules
  - `graphics/` - Graphic assets and drawing procedures
  - `levels/` - Level data
- `assets/` - BMP images (Title screen, Game Over, Victory)
- `tasm/` - Assembler and Linker binaries
