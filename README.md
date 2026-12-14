# Slime

Catch the slimes before they hit the platforms. Each catch earns a point, each miss costs one, and a miss at zero ends the run. The slimes fall faster with every wave.

| Main menu | Gameplay |
| :---: | :---: |
| Move the mouse to shift the mountain layers. | Jump between platforms to catch falling slimes. |
| [![Slime title screen over a mountain sunset](docs/menu.png)](docs/menu.png) | [![Player jumping towards a blue slime in the moonlit arena](docs/game.png)](docs/game.png) |

## Play locally

Import `project.godot` in **Godot 4.3**, press **F5**, then select **Play**.

Use **←** and **→** to move. Hold **Space** for a higher jump or release it early to drop quickly.

## Engine compatibility

Tested with **Godot 4.3 stable**. The level uses two `TileMap` nodes for collision detection and scoring. Godot 4.3 still supports [`TileMap`](https://docs.godotengine.org/en/4.3/classes/class_tilemap.html), so you can play even if the editor shows a deprecation warning recommending `TileMapLayer`.

## Credits

Game design and GDScript by [Pratik Kumar Singh](https://github.com/Pratik0182). Mountain backgrounds by [Luis Zuno (@ansimuz)](https://ansimuz.itch.io/). The menu and score use Public Pixel.
