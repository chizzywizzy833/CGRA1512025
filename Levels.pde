
// Level Select Class (No Back Button)

class LevelSelect {

  // Draw the level select screen
  void draw() {
    background(220, 200, 255);
    textAlign(CENTER);

    // Title
    fill(0);
    textSize(50);
    text("Select Level", width / 2, 100);

    // Level buttons
    textSize(40);
    for (int i = 1; i <= 7; i++) {
      fill(50, 150, 50);                         // button color
      rect(width / 2 - 100, 150 + i * 80, 200, 60); // button rectangle

      fill(0);                                   // text color
      text("Level " + i, width / 2, 150 + i * 80 + 40); // button label
    }
  }

  // Handle mouse clicks on buttons
  void handleClick(int mx, int my) {
    for (int i = 1; i <= 7; i++) {
      if (mx > width / 2 - 100 && mx < width / 2 + 100 &&
        my > 150 + i * 80 && my < 150 + i * 80 + 60) {
        currentLevel = i;
        loadLevel(currentLevel);
        gameState = GameState.PLAYING;
      }
    }
  }
}
