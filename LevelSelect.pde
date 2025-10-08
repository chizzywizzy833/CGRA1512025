
// Load Level by Number

void loadLevel(int n) {
  // Clear previous level objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  switches.clear();
  gates.clear();
  gameKey = null;
  door = null;

  // Load the selected level
  switch(n) {
  case 1:
    loadLevel1();
    break;
  case 2:
    loadLevel2();
    break;
  case 3:
    loadLevel3();
    break;
  case 4:
    loadLevel4();
    break;
  case 5:
    loadLevel5();
    break;
  case 6:
    loadLevel6();
    break;
  case 7:
    loadLevel7();
    break;
  default:
    println("Level " + n + " does not exist.");
    return;
  }

  //Show level title
  showLevelTitle(n);
}
