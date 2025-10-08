
// Main Menu Class

class Menu {

  // Draw the main menu screen
  void draw() {
    background(200, 220, 255);
    textAlign(CENTER);

    // Title
    fill(0);
    textSize(60);
    text("Get the Ball Rolling", width / 2, height / 4);

    // Start Game Button
    textSize(40);
    fill(50, 150, 50);                               // button color
    rect(width / 2 - 150, height / 2 - 60, 300, 60); // button rectangle
    fill(0);                                         // text color
    text("Start Game", width / 2, height / 2 - 20); // button label

    // Instructions Button
    fill(50, 50, 200);                               // button color
    rect(width / 2 - 150, height / 2 + 20, 300, 60); // button rectangle
    fill(255);                                       // text color
    text("Instructions", width / 2, height / 2 + 60);// button label
  }

  // Handle mouse clicks on menu buttons
  void handleClick(int mx, int my) {
    if (mx > width / 2 - 150 && mx < width / 2 + 150) {
      // Start Game button
      if (my > height / 2 - 60 && my < height / 2) {
        gameState = GameState.LEVELSELECT;
      }
      // Instructions button
      if (my > height / 2 + 20 && my < height / 2 + 80) {
        gameState = GameState.INSTRUCTIONS;
      }
    }
  }
}
