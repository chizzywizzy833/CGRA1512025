// ================================
// Obstacles: Box, Key, Door, Button, Gate
// ================================

// Box Class
class Box {
  float x, y, w, h;
  float speedX = 0;
  float speedY = 0;
  boolean onGround = false;
  float gravity = 0.8;

  Box(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }

void update(ArrayList<float[]> platforms, ArrayList<float[]> walls) {
  // Apply gravity
  speedY += gravity;
  speedY = min(speedY, 20);
  
  // --- Horizontal movement with wall collision ---
  x += speedX;
  
  for (float[] wall : walls) {
    float wx = wall[0];
    float wy = wall[1];
    float ww = wall[2];
    float wh = wall[3];
    
    // Check if box overlaps with wall after horizontal movement
    if (x + w > wx && x < wx + ww && y + h > wy && y < wy + wh) {
      if (speedX > 0) {
        // Moving right, push back to left edge of wall
        x = wx - w;
      } else if (speedX < 0) {
        // Moving left, push back to right edge of wall
        x = wx + ww;
      }
      speedX = 0;
    }
  }
  
  speedX *= 0.8; // friction
  
  // --- Vertical movement with collision ---
  y += speedY;
  onGround = false;
  
  // Check platforms
  for (float[] platform : platforms) {
    float px = platform[0];
    float py = platform[1];
    float pw = platform[2];
    float ph = platform[3];
    
    if (x + w > px && x < px + pw && y + h > py && y < py + ph) {
      if (speedY > 0) {
        // Falling down, land on top
        y = py - h;
        speedY = 0;
        onGround = true;
      } else if (speedY < 0) {
        // Moving up, hit bottom
        y = py + ph;
        speedY = 0;
      }
    }
  }
  
  // Check walls
  for (float[] wall : walls) {
    float wx = wall[0];
    float wy = wall[1];
    float ww = wall[2];
    float wh = wall[3];
    
    if (x + w > wx && x < wx + ww && y + h > wy && y < wy + wh) {
      if (speedY > 0) {
        // Falling down, land on top of wall
        y = wy - h;
        speedY = 0;
        onGround = true;
      } else if (speedY < 0) {
        // Moving up, hit bottom of wall
        y = wy + wh;
        speedY = 0;
      }
    }
  }
}

  void draw() {
    fill(139, 69, 19); // Brown
    rect(x, y, w, h);
  }
}


// Key Class
class Key {
  float x, y, w, h;
  boolean collected = false;
  
  Key(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  
  void draw() {
    if (!collected) {
      image(keyImg, x, y, w, h);
    }
  }
}

// Door Class
class Door {
  float x, y, w, h;
  boolean open = false;
  
  Door(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  
  void draw() {
    if (open) {
      image(doorOpenImg, x, y, w, h);
    } else {
      image(doorClosedImg, x, y, w, h);
    }
  }
}

// Button Class
class Button {
  float x, y, w, h;
  boolean pressed = false;
  
  Button(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  
  void draw() {
    if (!pressed) {
      image(buttonImg, x, y, w, h);
    }
  }
}

// Gate Class
class Gate {
  float x, y, w, h;
  boolean active = true;
  
  Gate(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }
  
  void update(ArrayList<float[]> walls) {
    if (active) {
      fill(100, 100, 255);
      rect(x, y, w, h);
      
      // Add to walls if not already there
      boolean gateInWalls = false;
      for (float[] wall : walls) {
        if (wall[0] == x && wall[1] == y) {
          gateInWalls = true;
          break;
        }
      }
      if (!gateInWalls) {
        walls.add(new float[]{x, y, w, h});
      }
    } else {
      // Remove from walls
      for (int i = walls.size()-1; i >= 0; i--) {
        float[] wall = walls.get(i);
        if (wall[0] == x && wall[1] == y) {
          walls.remove(i);
        }
      }
    }
  }
}
