void loadLevel3() {
  // Player starting position
  player.reset(100, height * 0.7 - 20);
  
  // Ground
  platforms.add(new float[]{0, height * 0.7, width, height - height * 0.7});
  
  // Ceiling
  walls.add(new float[]{0, 0, width, 40});
  
  // Left section - starting area with button
  platforms.add(new float[]{0, height * 0.7 - 130, 180, 20}); // platform to reach button
  
  // Middle section - vertical chamber with gate
  walls.add(new float[]{300, height * 0.7 - 290, 20, 300}); // left wall of chamber
  walls.add(new float[]{500, height * 0.7 - 520, 20, 400}); // right wall of chamber
  platforms.add(new float[]{320, height * 0.7 - 150, 120, 20}); // floor inside chamber
  
  // Right section - path to door
  platforms.add(new float[]{600, height * 0.7 - 50, 100, 20}); // stepping stone
  platforms.add(new float[]{750, height * 0.7 - 100, 150, 20}); // platform near door
  
  platforms.add(new float[]{200, height * 0.7 - 60, 100, 20}); 
  platforms.add(new float[]{200, height * 0.7 - 210, 100, 20}); 
  
  // Button (on the left raised platform)
  button = new Button(3, height * 0.7 - 205, 100, 100);
  
  // Gate (blocks access to upper chamber - acts as ceiling)
  gate = new Gate(320, height * 0.7 - 300, 180, 20);
  
  // Key (sits on platform above the gate)
  gameKey = new Key(320, height * 0.7 - 210, 60, 60);
  
  // Door (on the right side)
  door = new Door(800, height * 0.7 - 230, 100, 150);
}
