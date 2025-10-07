void loadLevel5() {
  println("Loading Level 5...");
  
  // Player starting position
  player.reset(100, 80);
  
  // Ground parts
  platforms.add(new float[]{0, height * 0.7, width, 400}); // main floor
  
  // Platform up top
  platforms.add(new float[]{0, height * 0.7 - 400, width - 600, 30}); // floor up top
  walls.add(new float[]{400, height * 0.7 - 400, 30, 150}); // left side wall of gap
  platforms.add(new float[]{400, height-500, 280, 30}); // bottom part of gap
  walls.add(new float[]{650, height * 0.7 - 400, 30, 150}); // right side wall of gap
  platforms.add(new float[]{650, height * 0.7 - 400, 250, 30}); // floor up top
  
  // Small platform above for fun
  platforms.add(new float[]{0, height * 0.7 - 130, 150, 20});
  
  // Boxes
  boxes.add(new Box(320, 80, 50, 50)); // positioned near gap
  boxes.add(new Box(320, height * 0.7 - 60, 50, 50)); // positioned near gap
  
  // Key
  gameKey = new Key(75, height * 0.7 - 190, 40, 40);
  
  // Door
  door = new Door(width - 150, height * 0.7 - 120, 80, 120);
  
  // No button or gate in this level
  button = null;
  gate = null;
}
