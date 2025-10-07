// ================================
// Menu Class
// ================================

class Menu {
  
  void draw() {
    background(200, 220, 255);
    textAlign(CENTER);
    fill(0);
    textSize(60);
    text("Get the Ball Rolling", width/2, height/4);
    
    textSize(40);
    fill(50, 150, 50);
    rect(width/2-150, height/2-60, 300, 60);
    fill(0);
    text("Start Game", width/2, height/2-20);
    
    fill(50, 50, 200);
    rect(width/2-150, height/2+20, 300, 60);
    fill(255);
    text("Instructions", width/2, height/2+60);
  }
  
  void handleClick(int mx, int my) {
    if (mx > width/2 - 150 && mx < width/2 + 150) {
      if (my > height/2 - 60 && my < height/2) {
        gameState = GameState.LEVELSELECT;
      }
      if (my > height/2 + 20 && my < height/2 + 80) {
        gameState = GameState.INSTRUCTIONS;
      }
    }
  }
}
