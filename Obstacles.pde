
// Obstacles: Box, Key, Door, Switch, Gate



// Box Class

// ================================
// Box Class (with isBlockedRight/Left)
// ================================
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

  void update(ArrayList<float[]> platforms, ArrayList<float[]> walls, ArrayList<Box> boxes) {
    // Gravity
    speedY += gravity;
    speedY = min(speedY, 20);
    y += speedY;

    // Horizontal
    x += speedX;

    // Horizontal collision with walls
    for (float[] wall : walls) {
      if (y + h > wall[1] && y < wall[1] + wall[3]) {
        if (speedX > 0 && x + w > wall[0] && x < wall[0]) x = wall[0] - w;
        if (speedX < 0 && x < wall[0] + wall[2] && x + w > wall[0] + wall[2]) x = wall[0] + wall[2];
      }
    }

    // Horizontal collision with other boxes
    for (Box b : boxes) {
      if (b != this && collides(b)) {
        if (speedX > 0) x = b.x - w;
        if (speedX < 0) x = b.x + b.w;
      }
    }

    // Apply friction
    speedX *= 0.8;

    // Vertical collision with platforms
    onGround = false;
    for (float[] p : platforms) {
      if (x + w > p[0] && x < p[0] + p[2]) {
        if (speedY > 0 && y + h > p[1] && y + h - speedY <= p[1]) {
          y = p[1] - h;
          speedY = 0;
          onGround = true;
        } else if (speedY < 0 && y < p[1] + p[3] && y - speedY >= p[1] + p[3]) {
          y = p[1] + p[3];
          speedY = 0;
        }
      }
    }

    // Vertical collision with other boxes
    for (Box b : boxes) {
      if (b != this && collides(b)) {
        if (speedY > 0) {
          y = b.y - h;
          speedY = 0;
          onGround = true;
        } else if (speedY < 0) {
          y = b.y + b.h;
          speedY = 0;
        }
      }
    }
  }

  boolean collides(Box other) {
    return x + w > other.x && x < other.x + other.w && y + h > other.y && y < other.y + other.h;
  }

  boolean isBlockedRight(ArrayList<float[]> walls, ArrayList<Box> boxes) {
    for (float[] wall : walls) {
      if (y + h > wall[1] && y < wall[1] + wall[3] && x + w + 1 > wall[0] && x + w < wall[0] + wall[2])
        return true;
    }
    for (Box b : boxes) {
      if (b != this && y + h > b.y && y < b.y + b.h && x + w + 1 > b.x && x + w < b.x + b.w)
        return true;
    }
    return false;
  }

  boolean isBlockedLeft(ArrayList<float[]> walls, ArrayList<Box> boxes) {
    for (float[] wall : walls) {
      if (y + h > wall[1] && y < wall[1] + wall[3] && x - 1 < wall[0] + wall[2] && x > wall[0])
        return true;
    }
    for (Box b : boxes) {
      if (b != this && y + h > b.y && y < b.y + b.h && x - 1 < b.x + b.w && x > b.x)
        return true;
    }
    return false;
  }

  void draw() {
    fill(139, 69, 19);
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
    if (!collected) image(keyImg, x, y, w, h);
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
    image(open ? doorOpenImg : doorClosedImg, x, y, w, h);
  }
}


// Switch Class (Lever)

class Switch {
  float x, y, w, h;
  boolean activated = false;

  Switch(float x, float y, float w, float h) {
    this.x = x;
    this.y = y;
    this.w = w;
    this.h = h;
  }

  void draw() {
    pushMatrix();
    translate(x + w / 2, y + h);

    // Base
    fill(80);
    rect(-w / 3, -5, w * 0.66, 10);

    // Lever arm
    stroke(60);
    strokeWeight(4);
    if (activated) line(0, 0, w / 2, -h * 0.7);
    else line(0, 0, -w / 2, -h * 0.7);

    // Handle
    noStroke();
    fill(activated ? color(50, 200, 50) : color(200, 50, 50));
    ellipse(activated ? w / 2 : -w / 2, -h * 0.7, 12, 12);

    popMatrix();
  }
}


// Gate Class (Block/Barrier)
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
      // Draw gate blocks
      for (float gy = y; gy < y + h; gy += 25) {
        for (float gx = x; gx < x + w; gx += 25) {
          fill(((int)(gx/25)+(int)(gy/25))%2==0 ? color(200, 50, 50) : color(50, 50, 200));
          rect(gx, gy, 25, 25);
          stroke(30);
          strokeWeight(2);
          noFill();
          rect(gx, gy, 25, 25);
          noStroke();
        }
      }
      // Add gate to walls if not present
      boolean exists = false;
      for (float[] wall : walls) if (wall[0]==x && wall[1]==y) exists=true;
      if (!exists) walls.add(new float[]{x, y, w, h});
    } else {
      // Remove from walls when inactive
      for (int i = walls.size()-1; i>=0; i--) {
        float[] wall = walls.get(i);
        if (wall[0]==x && wall[1]==y) walls.remove(i);
      }
    }
  }
}
