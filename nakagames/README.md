# Bear Revival Quest

A 2D platformer game built in Godot where the main character solves puzzles with the help of scientists to bring an ancient bear back to life.

## Game Overview

**Story**: You play as a brave adventurer in a world where an ancient bear has been dormant for centuries. With the help of scientists and by solving mysterious puzzles, you must collect magical puzzle pieces to perform the revival ceremony and bring the bear back to life.

## How to Play

### Controls
- **WASD** or **Arrow Keys**: Move left/right
- **Space** or **W** or **Up Arrow**: Jump
- **E**: Interact with NPCs and objects

### Objective
1. **Explore the Level**: Navigate through platforms and collect all 3 puzzle pieces scattered around the level
2. **Talk to the Scientist**: Interact with Dr. Elena Rodriguez who will guide you through the process
3. **Collect Puzzle Pieces**: Find and collect all the colorful puzzle pieces (yellow, blue, and purple)
4. **Revive the Bear**: Once all pieces are collected, talk to the scientist to begin the bear revival ceremony
5. **Watch the Magic Happen**: Witness Bruno the Ancient Bear come back to life!

## Project Structure

```
nakagames/
├── project.godot           # Main Godot project file
├── scenes/                 # Game scenes
│   ├── Main.tscn          # Main game scene
│   ├── Level.tscn         # Level layout with platforms
│   ├── Player.tscn        # Player character
│   ├── Scientist.tscn     # Scientist NPC
│   ├── Bear.tscn          # Bear character
│   └── PuzzlePiece.tscn   # Collectible puzzle pieces
├── scripts/               # GDScript files
│   ├── Main.gd            # Game state management
│   ├── Level.gd           # Level logic
│   ├── Player.gd          # Player movement and interaction
│   ├── Scientist.gd       # Scientist behavior and dialogue
│   ├── Bear.gd            # Bear revival mechanics
│   └── PuzzlePiece.gd     # Puzzle piece collection
├── assets/                # Game assets
│   ├── textures/          # Sprite textures (empty for now)
│   └── audio/             # Sound effects and music (empty for now)
└── icon.svg               # Game icon
```

## Features Implemented

### Core Gameplay
- **2D Platformer Movement**: Smooth character movement with jumping and physics
- **Puzzle Collection System**: Interactive puzzle pieces that disappear when collected
- **NPC Interaction**: Talk to the scientist for guidance and story progression
- **Bear Revival Mechanic**: Animated sequence showing the bear coming back to life

### Game Systems
- **State Management**: Track puzzle completion and game progression
- **Dialogue System**: Basic NPC conversation system
- **Physics Layers**: Proper collision detection between player, ground, and interactive objects
- **Visual Feedback**: Color-coded puzzle pieces and particle effects for bear revival

### User Interface
- **Game Title**: "Bear Revival Quest" displayed at the top
- **Progress Counter**: Shows how many puzzle pieces have been collected (X/3)
- **Control Instructions**: On-screen display of game controls
- **Console Messages**: Story and interaction feedback in the console

## How to Run

1. **Install Godot 4.2+**: Download from [https://godotengine.org](https://godotengine.org)
2. **Open Project**: Launch Godot and open the `project.godot` file
3. **Run Game**: Press F5 or click the "Play" button
4. **Select Main Scene**: Choose `scenes/Main.tscn` as the main scene when prompted

## Game Flow

1. **Start**: Player spawns on the left side of the level
2. **Exploration**: Jump between platforms to reach puzzle pieces
3. **Collection**: Walk into or near puzzle pieces to collect them automatically
4. **Interaction**: Approach the scientist and press E to talk
5. **Completion**: After collecting all pieces, talk to scientist again to trigger bear revival
6. **Victory**: Watch the magical bear revival animation and celebration!

## Expansion Ideas

This is a base version that can be expanded with:
- **More Levels**: Additional stages with different layouts and challenges
- **More Puzzle Types**: Switch puzzles, key-door mechanisms, pressure plates
- **Multiple Scientists**: Different NPCs with unique specialties and dialogue
- **Enhanced Graphics**: Custom sprites, animations, and visual effects
- **Sound Design**: Background music, sound effects, and voice acting
- **Story Elements**: Cutscenes, backstory, and character development
- **Enemies**: Obstacles and creatures to avoid or defeat
- **Power-ups**: Special abilities or temporary enhancements

## Technical Notes

- Built with **Godot 4.2** using GDScript
- Uses **CharacterBody2D** for smooth player movement
- Implements **Area2D** for interaction detection
- Utilizes **signals** for communication between game objects
- Organized with proper **collision layers** for different object types

Enjoy your bear revival adventure! 🐻✨
