
// Load Level 7

void loadLevel7() {
  //  Reset player position
  player.reset(100, 255);

  // Clear previous objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();


  // Top Left Box (closed)

  platforms.add(new float[]{100, 360, 120, 10});
  walls.add(new float[]{100, 300, 10, 70}); // left wall
  walls.add(new float[]{210, 300, 10, 70}); // right wall


  // Top Right Box (open top)

  platforms.add(new float[]{860, 360, 120, 10});
  walls.add(new float[]{840, 300, 10, 70});
  walls.add(new float[]{970, 300, 10, 70});


  // Bottom Left Box (open top)

  platforms.add(new float[]{100, 700, 120, 10});


  // Bottom Right Box

  platforms.add(new float[]{860, 700, 120, 10});
  walls.add(new float[]{840, 640, 10, 70});
  walls.add(new float[]{970, 640, 10, 70});


  // Big POPPA IN THE CENTRE

  float centerX = 450;
  float centerY = 350;
  float bigW = 200;
  float bigH = 200;

  walls.add(new float[]{centerX, centerY, 10, bigH});             // left wall
  walls.add(new float[]{centerX + bigW - 10, centerY, 10, bigH}); // right wall
  platforms.add(new float[]{centerX, centerY + bigH - 10, bigW, 10}); // bottom floor


  // Tiny Platforms Around Big Box

  // Left side
  platforms.add(new float[]{300, 360, 60, 10});
  platforms.add(new float[]{300, 460, 60, 10});
  platforms.add(new float[]{300, 550, 60, 10});

  // Right side
  platforms.add(new float[]{720, 370, 60, 10});
  platforms.add(new float[]{690, 440, 60, 10});
  platforms.add(new float[]{700, 530, 60, 10});

  // Bottom stepping platforms - staggered left and right
  platforms.add(new float[]{280, 700, 80, 10}); // slightly left
  platforms.add(new float[]{480, 700, 80, 10}); // slightly left
  platforms.add(new float[]{690, 700, 80, 10}); // keep as is
  platforms.add(new float[]{720, 620, 80, 10}); // slightly right

  // Key and Door

  gameKey = new Key(950, 670, 40, 40);
  door = new Door(525, 480, 100, 150);


  // Switches and Gates

  // Bottom Left Box
  switches.add(new Switch(150, 650, 40, 50));
  gates.add(new Gate(825, 280, 155, 10));

  // Top Right Box
  switches.add(new Switch(900, 330, 40, 30));
  gates.add(new Gate(80, 275, 155, 10));

  // Top Left Box
  switches.add(new Switch(150, 330, 40, 30));
  gates.add(new Gate(825, 615, 155, 10));

  // Bottom Right Box
  switches.add(new Switch(900, 670, 40, 30));
  gates.add(new Gate(455, 320, 200, 10));

  // Show level title
  showLevelTitle(7);
}
