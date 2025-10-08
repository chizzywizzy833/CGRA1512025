
// Load Level 6

void loadLevel6() {
  // ----- Reset player position -----
  player.reset(100, height * 0.7 - 20);

  //Clear previous objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();

  // Platforms
  platforms.add(new float[]{0, height * 0.7, width, height - height * 0.7}); // floor
  platforms.add(new float[]{200, 200, 850, 20});                            // top ground

  // Vertical stack of platforms to reach key - spread out a bit
  platforms.add(new float[]{20, 200, 50, 10}); // bottom
  platforms.add(new float[]{140, 250, 50, 10}); // move right a bit
  platforms.add(new float[]{20, 300, 50, 10});
  platforms.add(new float[]{140, 350, 50, 10});
  platforms.add(new float[]{20, 400, 50, 10});
  platforms.add(new float[]{140, 450, 50, 10});
  platforms.add(new float[]{20, 500, 50, 10}); // top


  platforms.add(new float[]{900, 420, 100, 10});  // platform for switch
  platforms.add(new float[]{220, 440, 150, 10});  // platform for door

  //Walls
  walls.add(new float[]{0, 0, width, 40});        // ceiling
  walls.add(new float[]{0, 0, 20, height});       // back wall
  walls.add(new float[]{200, 200, 20, 250});     // right side wall

  // Key & Boxes
  gameKey = new Key(800, 165, 60, 60);
  boxes.add(new Box(200, 400, 60, 60));          // box near key

  // Door
  door = new Door(280, 380, 100, 150);

  // Switch & Gate
  switches.add(new Switch(950, 380, 50, 40));
  gates.add(new Gate(360, 220, 20, 210));

  //Show level title
  showLevelTitle(6);
}
