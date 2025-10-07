// ================================
// Main Game File
// ================================

GameState gameState = GameState.MENU;
int currentLevel = 1;

// Sprites
PImage keyImg;
PImage doorSheet;
PImage doorClosedImg;
PImage doorOpenImg;
PImage buttonImg;
PImage boxImg;

Player player;
ArrayList<Box> boxes = new ArrayList<Box>();
ArrayList<float[]> platforms = new ArrayList<float[]>();
ArrayList<float[]> walls = new ArrayList<float[]>();

Key gameKey;
Door door;
Button button;
Gate gate;

Menu menu;
LevelSelect levelSelect;

void setup() {
  size(1000, 800, P2D);
  noStroke();

  // Load sprites
  keyImg = loadImage("key.png");
  doorSheet = loadImage("Door.png");
  buttonImg = loadImage("button.png");
  boxImg = loadImage("box.png");

  int frameWidth = doorSheet.width;
  int frameHeight = doorSheet.height / 2;
  doorClosedImg = doorSheet.get(0, 0, frameWidth, frameHeight);
  doorOpenImg = doorSheet.get(0, frameHeight, frameWidth, frameHeight);

  menu = new Menu();
  levelSelect = new LevelSelect();
  player = new Player(100, height * 0.7 - 20);
  
  loadLevel(currentLevel);
}

void draw() {
  background(255);

  switch(gameState) {
    case MENU:
      menu.draw();
      return;
    case INSTRUCTIONS:
      drawInstructions();
      return;
    case LEVELSELECT:
      levelSelect.draw();
      return;
    case PLAYING:
      break;
  }

  // Draw platforms
  fill(139, 69, 19);
  for (float[] p : platforms) rect(p[0], p[1], p[2], p[3]);

  // Draw walls
  for (float[] w : walls) rect(w[0], w[1], w[2], w[3]);

  // Update and draw boxes
for (Box b : boxes) {
  b.update(platforms, walls);
  b.draw();
}

  // Update player
  player.update(platforms, walls, boxes);
  player.draw();

  // Draw game objects
  if (gameKey != null) gameKey.draw();
  if (door != null) door.draw();
  if (button != null) button.draw();
  if (gate != null) gate.update(walls);

  // Check collisions
  checkCollisions();

  // Falling off map
  if (player.y > height + 200) resetLevel();
}

void checkCollisions() {
  // Key collection
  if (gameKey != null && !gameKey.collected && 
      dist(player.x, player.y, gameKey.x + gameKey.w/2, gameKey.y + gameKey.h/2) < (player.w/2 + gameKey.w/2)) {
    gameKey.collected = true;
    if (door != null) door.open = true;
  }

  // Door collision
  if (door != null && door.open && 
      dist(player.x, player.y, door.x + door.w/2, door.y + door.h/2) < (player.w/2 + door.w/2)) {
    println("Level " + currentLevel + " Complete!");
    nextLevel();
  }

  // Button collision
  if (button != null && !button.pressed && 
      player.x + player.w/2 > button.x && player.x - player.w/2 < button.x + button.w &&
      player.y + player.h/2 > button.y && player.y - player.h/2 < button.y + button.h) {
    button.pressed = true;
    if (gate != null) gate.active = false;
    println("Button pressed! Gate opened.");
  }
}

void drawInstructions() {
  background(255, 250, 200);
  textAlign(CENTER);
  fill(0);
  textSize(50);
  text("Instructions", width/2, height/4);
  textSize(30);
  text("Move: A / D or Arrow Keys\nJump: Space / Up Arrow\nReset: R\nPush Boxes into place!\nGoal: Collect the key and reach the door!", width/2, height/2);
  textSize(20);
  text("Click anywhere to return to menu", width/2, height - 100);
}

void keyPressed() {
  if (gameState == GameState.PLAYING) {
    player.keyPressed(key, keyCode);
    if (key == 'r' || key == 'R') resetLevel();
  }
}

void keyReleased() {
  player.keyReleased(key, keyCode);
}

void mousePressed() {
  switch(gameState) {
    case MENU:
      menu.handleClick(mouseX, mouseY);
      break;
    case LEVELSELECT:
      levelSelect.handleClick(mouseX, mouseY);
      break;
    case INSTRUCTIONS:
      gameState = GameState.MENU;
      break;
  }
}

void nextLevel() {
  currentLevel++;
  if (currentLevel > 5) {
    println("All levels complete! Returning to menu.");
    currentLevel = 1;
    gameState = GameState.MENU;
    return;
  }
  loadLevel(currentLevel);
}

void resetLevel() {
  loadLevel(currentLevel);
}
