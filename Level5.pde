
// Load Level 5

void loadLevel5() {
  println("Loading Level 5...");

  //Reset player position
  player.reset(100, 80);

  //Clear previous objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();

  // Platforms
  platforms.add(new float[]{0, height * 0.7, width, 400});                 // main ground
  platforms.add(new float[]{0, height * 0.7 - 400, width - 600, 30});      // top floor
  platforms.add(new float[]{400, height - 500, 280, 30});                  // bottom part of gap
  platforms.add(new float[]{650, height * 0.7 - 400, 250, 30});            // top floor right
  platforms.add(new float[]{0, height * 0.7 - 130, 150, 20});              // small fun platform

  //  Walls
  walls.add(new float[]{400, height * 0.7 - 400, 30, 150}); // left wall of gap
  walls.add(new float[]{650, height * 0.7 - 400, 30, 150}); // right wall of gap

  //  Boxes
  boxes.add(new Box(540, 80, 50, 50));                   // positioned near gap
  boxes.add(new Box(320, height * 0.7 - 60, 50, 50));   // positioned near gap

  // Key & Door
  gameKey = new Key(75, height * 0.7 - 190, 60, 60);
  door = new Door(width - 150, 505, 100, 150);

  // No switch or gate in this level

  //Show level title
  showLevelTitle(5);
}
