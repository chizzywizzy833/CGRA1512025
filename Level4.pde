
// Load Level 4
void loadLevel4() {
  // ----- Reset player position -----
  player.reset(350, height * 0.7 - 20);

  // clear previous objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();

  //Platforms
  // Key side platforms
  platforms.add(new float[]{0, height * 0.7, 1000, 400});   // main ground
  platforms.add(new float[]{250, 500, 60, 20});             // floating platform 1
  platforms.add(new float[]{400, 450, 60, 20});             // floating platform 2
  platforms.add(new float[]{250, 400, 60, 20});             // floating platform 3
  platforms.add(new float[]{400, 370, 60, 20});             // floating platform 4

  // Door side platforms
  platforms.add(new float[]{500, 500, 60, 20});
  platforms.add(new float[]{500, 420, 30, 20});

  //Walls
  walls.add(new float[]{500, height * 0.7 - 200, 20, 200}); // middle wall
  walls.add(new float[]{0, 0, width, 40});                  // ceiling
  walls.add(new float[]{0, 0, 165, 400});                  // left side wall

  //Key & Door
  gameKey = new Key(20, height * 0.7 - 70, 60, 60);
  door = new Door(900, 510, 100, 150);

  //  Switch & Gates
  switches.add(new Switch(800, 510, 40, 50));
  gates.add(new Gate(100, 400, 20, 160));

  // Show level title
  showLevelTitle(4);
}
