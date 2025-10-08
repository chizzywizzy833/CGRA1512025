
// Load Level 1

void loadLevel1() {
  // Reset player position
  player.reset(100, height * 0.7 - 20);

  // Platforms
  // Ground platform
  platforms.add(new float[]{0, height * 0.7, width, height - height * 0.7});

  // Walls
  // Ceiling
  walls.add(new float[]{0, 0, width, 40});

  // Key
  gameKey = new Key(400, 510, 60, 60);

  // Door
  door = new Door(750, 505, 100, 150);

  // Clear boxes, switches, gates for a fresh level
  boxes.clear();
  switches.clear();
  gates.clear();

  // Show level title
  showLevelTitle(1);
}
