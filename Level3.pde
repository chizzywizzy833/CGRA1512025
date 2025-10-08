// ================================
// Load Level 3
// ================================
void loadLevel3() {
  // ----- Reset player position -----
  player.reset(100, height * 0.7 - 20);

  // ----- Clear previous objects -----
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();

  //Ground & Ceiling
  platforms.add(new float[]{0, height * 0.7, width, height - height * 0.7}); // ground
  walls.add(new float[]{0, 0, width, 40}); // ceiling

  // Left Section: Starting area
  platforms.add(new float[]{0, height * 0.7 - 130, 180, 20}); // platform to reach switch
  switches.add(new Switch(50, 390, 30, 40));                   // switch on raised platform

  // Middle Section: Vertical chamber
  walls.add(new float[]{300, height * 0.7 - 290, 20, 300});   // left wall of chamber
  walls.add(new float[]{500, height * 0.7 - 520, 20, 400});   // right wall of chamber
  platforms.add(new float[]{320, height * 0.7 - 150, 120, 20}); // floor inside chamber
  gates.add(new Gate(320, height * 0.7 - 300, 180, 20));      // gate blocking upper chamber

  // Right Section: Path to door
  platforms.add(new float[]{600, height * 0.7 - 50, 100, 20});   // stepping stone
  platforms.add(new float[]{750, height * 0.7 - 100, 150, 20});  // platform near door
  platforms.add(new float[]{200, height * 0.7 - 60, 100, 20});   // extra small platform
  platforms.add(new float[]{200, height * 0.7 - 210, 100, 20});  // elevated platform

  // ----- Key & Door -----
  gameKey = new Key(370, 500, 60, 60);                           // key above gate
  door = new Door(820, height * 0.7 - 160, 100, 150);            // door on right side

  //Show level title
  showLevelTitle(3);
}
