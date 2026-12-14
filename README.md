# Global Tint UI

A player-facing mod for Minetest/Luanti that lets you apply a cinematic color filter to your screen. 

Whether you want a warm evening glow, a cold noir atmosphere, or a custom color for your gameplay, this mod has you covered.

## Features
* **11 Presets:** Includes warm, cool, noir, red, green, blue, purple, etc.
* **Custom Hex Colors:** Use any color you want (e.g., `/tint #FF00FF 15`).
* **Adjustable Intensity:** Set the tint from 1% (barely noticeable) to 100% (full color).
* **Persistence:** Your choice is saved and automatically restored when you rejoin the game.
* **No UI Blocking:** The tint is applied behind the HUD (`z_index = -400`), so your hotbar, health, and chat remain perfectly clear.

## Commands

* `/tint list` — Shows all available presets and your current setting.
* `/tint <preset> <1-100>` — Applies a preset (e.g., `/tint cool 15`).
* `/tint <#hex> <1-100>` — Applies a custom hex color (e.g., `/tint #5A3A10 10`).
* `/tint off` — Disables the tint.

*(Note: For the best visual results, keep the percentage between 5% and 20%. Higher values may make the screen look like a solid colored wall.)*

## Dependencies
Requires `global_tint_api`.

## License

- **Code:** GPL-3.0-only (Copyright (C) 2026 8a7l)

You are free to use, modify, and distribute this mod under the terms of these licenses.