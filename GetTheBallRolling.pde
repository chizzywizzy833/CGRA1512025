// ================================
// Main Game File
// ================================


// Level Title Fade Variables
String[] levelTitles;       // Holds titles for each level
String currentTitle = "";   // Current level title to display
float titleAlpha = 0;       // Transparency for fade effect
boolean fadingIn = false;
boolean fadingOut = false;
int titleDisplayStart = 0;
int titleDisplayDuration = 2000; // Duration title stays fully visible (ms)


// Game State/ The Assets
GameState gameState = GameState.MENU;
int currentLevel = 1;

// Sprites
PImage keyImg, doorSheet, doorClosedImg, doorOpenImg;
PImage tile, ballImg;

// Game Objects
Player player;
ArrayList<Box> boxes = new ArrayList<Box>();
ArrayList<float[]> platforms = new ArrayList<float[]>();
ArrayList<float[]> walls = new ArrayList<float[]>();
Key gameKey;
Door door;
ArrayList<Switch> switches = new ArrayList<Switch>();
ArrayList<Gate> gates = new ArrayList<Gate>();

Menu menu;
LevelSelect levelSelect;


// The Setup

void setup() {
  size(1000, 800, P2D);
  noStroke();

  // Load sprites
  keyImg = loadImage("key.png");
  doorSheet = loadImage("Door.png");
  tile = loadImage("tile.png");
  tile.resize(20, 20);
  noSmooth();
  ballImg = loadImage("ball.png");
  ballImg.resize(25, 25);

  // Load level titles
  levelTitles = loadStrings("level_titles.txt");

  // Extract door frames
  int frameWidth = doorSheet.width;
  int frameHeight = doorSheet.height / 2;
  doorClosedImg = doorSheet.get(0, 0, frameWidth, frameHeight);
  doorOpenImg = doorSheet.get(0, frameHeight, frameWidth, frameHeight);

  // Initialize UI and player
  menu = new Menu();
  levelSelect = new LevelSelect();
  player = new Player(100, height * 0.7 - 20, ballImg);

  loadLevel(currentLevel);
}


// Main Draw Loop

void draw() {
  background(173, 216, 230);

  // Draw appropriate screen based on game state
  switch (gameState) {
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
  for (float[] p : platforms) {
    for (float x = p[0]; x < p[0] + p[2]; x += tile.width) {
      for (float y = p[1]; y < p[1] + p[3]; y += tile.height) {
        imageMode(CORNER);
        image(tile, x, y);
      }
    }
  }

  // Draw walls
  for (float[] w : walls) {
    for (float x = w[0]; x < w[0] + w[2]; x += tile.width) {
      for (float y = w[1]; y < w[1] + w[3]; y += tile.height) {
        image(tile, x, y);
      }
    }
  }

  // Update & draw boxes
  for (Box b : boxes) {
    b.update(platforms, walls, boxes);
    b.draw();
  }

  // Update & draw player
  player.update(platforms, walls, boxes);
  player.draw();

  // Draw key and door
  if (gameKey != null) gameKey.draw();
  if (door != null) door.draw();

  // Draw switches and update gates
  for (Switch s : switches) s.draw();
  for (Gate g : gates) g.update(walls);

  // Collision checks
  checkCollisions();

  // Reset if player falls off map
  if (player.y > height + 200) resetLevel();

  // Draw fading level title last
  drawLevelTitle();
}


// Collision Checkers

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

  // Switch collisions
  for (int i = 0; i < switches.size(); i++) {
    Switch sw = switches.get(i);
    if (!sw.activated &&
      player.x + player.w/2 > sw.x && player.x - player.w/2 < sw.x + sw.w &&
      player.y + player.h/2 > sw.y && player.y - player.h/2 < sw.y + sw.h) {
      sw.activated = true;
      if (i < gates.size()) {
        gates.get(i).active = false;
        println("Switch " + i + " activated! Gate " + i + " opened.");
      }
    }
  }
}


// UI + Controlla

void drawInstructions() {
  background(255, 250, 200);
  textAlign(CENTER);
  fill(0);
  textSize(50);
  text("Instructions", width/2, height/4);
  textSize(30);
  text("Move: A / D or Arrow Keys\nJump: Space / Up Arrow\nReset: R\nGoal: Collect the key reach the door!\nYou'll figure out the rest :)", width/2, height/2);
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
  switch (gameState) {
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


// Level Title Fade Functions

void drawLevelTitle() {
  // Handle fade-in
  if (fadingIn) {
    titleAlpha += 20;
    if (titleAlpha >= 255) {
      titleAlpha = 255;
      fadingIn = false;
      titleDisplayStart = millis();
    }
  }
  // Handle delay at full opacity
  else if (!fadingIn && !fadingOut) {
    if (millis() - titleDisplayStart >= titleDisplayDuration) fadingOut = true;
  }
  // Handle fade-out
  else if (fadingOut) {
    titleAlpha -= 9;
    if (titleAlpha <= 0) {
      titleAlpha = 0;
      fadingOut = false;
    }
  }

  // Draw title
  if (titleAlpha > 0 && currentTitle != null) {
    textAlign(LEFT);
    textSize(20);
    fill(0, titleAlpha);
    float xPos = width/2;
    float yPos = height/3;

    // Customize positions for certain levels
    if (currentLevel == 2) {
      xPos = width/3;
      yPos = height/2;
    } else if (currentLevel == 3) {
      xPos = width*0.7;
      yPos = height/4;
    } else if (currentLevel == 5) {
      xPos = width*0.7;
      yPos = height/6;
    }

    text(currentTitle, xPos, yPos);
  }
}

void showLevelTitle(int level) {
  currentTitle = (level - 1 < levelTitles.length) ? levelTitles[level - 1] : "Level " + level;
  titleAlpha = 0;
  fadingIn = true;
  fadingOut = false;
  titleDisplayStart = millis();
}


//Managing the levels

void nextLevel() {
  currentLevel++;
  if (currentLevel > 7) {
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
