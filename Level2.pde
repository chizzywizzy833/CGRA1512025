void loadLevel2() {
  // Player starting position
  player.reset(100, height * 0.7 - 20);
  
  // Platforms
  platforms.add(new float[]{0, height * 0.7, 150, height - height * 0.7}); // first platform
  platforms.add(new float[]{800, height * 0.7, width - 800, height - height * 0.7});
  
  // Floating platforms
  platforms.add(new float[]{225, height * 0.7, 80, 20});
  platforms.add(new float[]{430, height * 0.7, 80, 20});
  platforms.add(new float[]{625, height * 0.7, 80, 20});
  
  // Walls (ceiling)
  walls.add(new float[]{1, 0, 1000, 40});
  
  // Key
  gameKey = new Key(450, height * 0.7 - 100, 60, 60);
  
  // Door
  door = new Door(800, height * 0.7 - 130, 100, 150);
  
  // No button or gate in this level
  button = null;
  gate = null;
}SS
