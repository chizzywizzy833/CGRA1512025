void loadLevel4() {
  // Player starting position
  player.reset(350, height * 0.7 - 20);
  
  // Platforms
  // Key side platforms
  platforms.add(new float[]{0, height * 0.7, 1000, 400});
  platforms.add(new float[]{250, 500, 60, 20}); //1
  platforms.add(new float[]{400, 450, 60, 20}); //2
  platforms.add(new float[]{250, 400, 60, 20}); //3
  platforms.add(new float[]{400, 370, 60, 20});
  
  // Door side platforms
  platforms.add(new float[]{610, 500, 60, 20});
  platforms.add(new float[]{610, 420, 30, 20});
  
  // Walls
  walls.add(new float[]{500, height * 0.7 - 200, 20, 200}); // middle wall
  walls.add(new float[]{0, 0, 1000, 40}); // ceiling
  walls.add(new float[]{0, 0, 165, 400}); // side wall
  
  // Key
  gameKey = new Key(20, height * 0.7 - 70, 60, 60);
  
  // Door
  door = new Door(900, height * 0.7 - 130, 100, 150);
  
  // Button
  button = new Button(750, height * 0.7 - 85, 200, 150);
  
  // Gate
     gate = new Gate(150, height * 0.7 - 150, 10, 150);
}
