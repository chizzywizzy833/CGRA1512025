void loadLevel1() {
  // Player starting position
  player.reset(100, height * 0.7 - 20);
  
  // Platforms (ground)
  platforms.add(new float[]{0, height * 0.7, width, height - height * 0.7});
  
  // Walls (ceiling)
  walls.add(new float[]{0, 0, 1000, 40});
  
  // Key
  gameKey = new Key(300, height * 0.7 - 65, 60, 60);
  
  // Door
  door = new Door(750, height * 0.7 - 130, 100, 150);
  
  // No button or gate in this level
  button = null;
  gate = null;
}
