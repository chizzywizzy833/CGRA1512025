// ================================
// Level Loading Function
// ================================

void loadLevel(int n) {
  // Clear existing objects
  platforms.clear();
  walls.clear();
  boxes.clear();
  
  if (n == 1) loadLevel1();
  else if (n == 2) loadLevel2();
  else if (n == 3) loadLevel3();
  else if (n == 4) loadLevel4();
  else if (n == 5) loadLevel5();
}
