# Slime

Catch the slimes before they hit the platforms. Each catch earns a point, each miss costs one, and a miss at zero ends the run. The slimes fall faster with every wave.

| Main menu | Gameplay |
| :---: | :---: |
| Move the mouse to shift the mountain layers. | Watch a run through the three-tier arena. |
| [![Slime title screen over a mountain sunset](docs/menu.png)](docs/menu.png) | [![Gameplay clip showing jumps, falling slimes, and the score changing](docs/gameplay.gif)](docs/gameplay.gif) |

## Play locally

Import `project.godot` in **Godot 4.3**, press **F5**, then select **Play**.

Use **←** and **→** to move. Hold **Space** for a higher jump or release it early to drop quickly.

## Engine compatibility

Tested with **Godot 4.3 stable**. The arena uses separate [`TileMapLayer`](https://docs.godotengine.org/en/4.3/classes/class_tilemaplayer.html) nodes for the ground and platforms. Jump through the stone ledges from below, then land on top to intercept slimes.

## Credits

Game design and GDScript by [Pratik Kumar Singh](https://github.com/Pratik0182). Mountain backgrounds by [Luis Zuno (@ansimuz)](https://ansimuz.itch.io/). The menu and score use Public Pixel.
