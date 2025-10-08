// ================================
// Load Level 2
// ================================
void loadLevel2() {
  // ----- Reset player position -----
  player.reset(100, height * 0.7 - 20);

  // Platforms
  // Ground platforms
  platforms.add(new float[]{0, height * 0.7, 150, height - height * 0.7});    // left ground
  platforms.add(new float[]{800, height * 0.7, width - 800, height - height * 0.7}); // right ground

  // Floating platforms
  platforms.add(new float[]{225, height * 0.7, 80, 20});
  platforms.add(new float[]{430, height * 0.7, 80, 20});
  platforms.add(new float[]{625, height * 0.7, 80, 20});

  // Walls
  // Ceiling
  walls.add(new float[]{0, 0, width, 40});

  // Key
  gameKey = new Key(450, 505, 60, 60);

  //Door
  door = new Door(900, 505, 100, 150);

  //Clear other objects
  boxes.clear();
  switches.clear();
  gates.clear();

  //Show level title
  showLevelTitle(2);
}
