// ================================
// Level Select Class
// ================================

class LevelSelect {
  
  void draw() {
    background(220, 200, 255);
    textAlign(CENTER);
    fill(0);
    textSize(50);
    text("Select Level", width/2, 100);
    textSize(40);
    
    for (int i = 1; i <= 5; i++) {
      fill(50, 150, 50);
      rect(width/2-100, 150 + i*100, 200, 60);
      fill(0);
      text("Level " + i, width/2, 150 + i*100 + 40);
    }
    
    fill(200, 50, 50);
    rect(width/2-100, 150+6*100, 200, 60);
    fill(255);
    text("Back", width/2, 150+6*100+40);
  }
  
  void handleClick(int mx, int my) {
    // Check level buttons
    for (int i = 1; i <= 5; i++) {
      if (mx > width/2 - 100 && mx < width/2 + 100 &&
          my > 150 + i*100 && my < 150 + i*100 + 60) {
        currentLevel = i;
        loadLevel(currentLevel);
        gameState = GameState.PLAYING;
      }
    }
    
    // Check back button
    if (mx > width/2 - 100 && mx < width/2 + 100 &&
        my > 150 + 6*100 && my < 150 + 6*100 + 60) {
      gameState = GameState.MENU;
    }
  }
}
