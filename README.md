# Space Shooter - Solar2D

A fast-paced 2D space shooter game built with [Solar2D](https://solar2d.com/) (formerly Corona SDK). Navigate through waves of enemies, dodge incoming fire, and rack up the highest score possible!

## Game Description

Space Shooter is an action-packed arcade-style game where you control a spaceship and must survive endless waves of enemies while scoring points. The game features:

- **Auto-fire gameplay**: Your ship continuously fires while playing
- **Intuitive drag controls**: Move your ship smoothly by dragging horizontally
- **Dynamic difficulty**: Enemies spawn and attack with increasing intensity
- **Score system**: Earn points by destroying enemies
- **Game over detection**: Survive contact with enemies to keep playing

## Gameplay Screenshots

### Gameplay
![Gameplay Screenshot](screenshots/gameplay_picture.png)

### Game Over
![Game Over Screenshot](screenshots/gameover_picture.png)

## How to Run

### Requirements
- [Solar2D simulator](https://solar2d.com/core/update/home/welcome.html) installed on your computer

### Steps
1. Download and install the Solar2D simulator
2. Open Solar2D and click **"Open"**
3. Navigate to this project folder and select **`main.lua`**
4. The game will launch in the simulator

### Controls
- **Drag left/right** on the screen to move your ship
- **Auto-fires** continuously while playing
- **Avoid enemies** to stay alive and continue scoring

## Project Structure
```
.
├── main.lua          # Game logic and implementation
├── config.lua        # Solar2D configuration
├── build.settings    # Build settings
├── README.md         # This file
└── screenshots/      # Game screenshots
    ├── gameplay_picture.png
    └── gameover_picture.png
```

## Technical Details
- **Framework**: Solar2D (Corona SDK)
- **Language**: Lua
- **Resolution**: 320x568 (mobile portrait)
- **FPS**: 60
- **Scaling**: Letterbox
