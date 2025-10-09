
// Player Class 

class Player {
  float x, y;          // Center position
  float w = 40, h = 40;
  float prevY;

  float speedX = 0;
  float speedY = 0;
  float gravity = 0.8;
  float moveSpeed = 4;
  float jumpStrength = -13;

  float angle = 0;
  float angularVelocity = 0;
  float friction = 0.92;
  float angularFriction = 0.98;

  boolean leftPressed = false;
  boolean rightPressed = false;
  boolean onGround = false;

  PImage sprite;

  Player(float x, float y, PImage sprite) {
    this.x = x;
    this.y = y;
    this.prevY = y;
    this.sprite = sprite;
  }

  void update(ArrayList<float[]> platforms, ArrayList<float[]> walls, ArrayList<Box> boxes) {
    prevY = y;

    // --- Apply gravity ---
    speedY += gravity;
    speedY = min(speedY, 20);
    y += speedY;

    // --- Build combined platform list (platforms + active gates) ---
    ArrayList<float[]> combinedPlatforms = new ArrayList<float[]>();
    combinedPlatforms.addAll(platforms);
    for (Gate g : gates) {
      if (g.active) combinedPlatforms.add(new float[]{g.x, g.y, g.w, g.h});
    }

    // --- Vertical collisions ---
    handleVerticalCollisions(combinedPlatforms, boxes);

    // --- Horizontal input ---
    if (leftPressed) speedX -= 0.5;
    if (rightPressed) speedX += 0.5;
    speedX = constrain(speedX, -moveSpeed, moveSpeed);

    // --- Horizontal collisions + box pushing ---
    handleHorizontalCollisions(walls, boxes);

    // --- Friction and rolling ---
    if (onGround) {
      speedX *= friction;
      angularVelocity = -speedX / (w / 2);
    } else {
      speedX *= 0.99;
      angularVelocity *= angularFriction;
    }

    // --- Update rotation ---
    angle += angularVelocity;
  }

  // --- Vertical collision handling ---
void handleVerticalCollisions(ArrayList<float[]> platforms, ArrayList<Box> boxes) {
  onGround = false;
  float bottom = y + h / 2;
  float top = y - h / 2;
  float prevBottom = prevY + h / 2;
  float prevTop = prevY - h / 2;

  // Platforms & Gates
  for (float[] p : platforms) {
    float px = p[0], py = p[1], pw = p[2], ph = p[3];
    boolean horizOverlap = x + w/2 > px && x - w/2 < px + pw;

    // Landing on top
    if (horizOverlap && prevBottom <= py && bottom >= py) {
      y = py - h / 2;
      speedY = 0;
      onGround = true;
    }

    // Hitting head
    if (horizOverlap && prevTop >= py + ph && top <= py + ph) {
      y = py + ph + h / 2;
      speedY = 0;
    }
  }

  // ✅ NEW: Walls as platforms too
  for (float[] wall : walls) {
    float wx = wall[0], wy = wall[1], ww = wall[2], wh = wall[3];
    boolean horizOverlap = x + w/2 > wx && x - w/2 < wx + ww;

    // Standing on top of wall
    if (horizOverlap && prevBottom <= wy && bottom >= wy) {
      y = wy - h / 2;
      speedY = 0;
      onGround = true;
    }

    // Bonking head under wall
    if (horizOverlap && prevTop >= wy + wh && top <= wy + wh) {
      y = wy + wh + h / 2;
      speedY = 0;
    }
  }

  // Boxes
  for (Box b : boxes) {
    boolean horizOverlap = x + w/2 > b.x && x - w/2 < b.x + b.w;

    // Landing on top of box
    if (horizOverlap && prevBottom <= b.y && bottom >= b.y) {
      y = b.y - h / 2;
      speedY = 0;
      onGround = true;
    }

    // Hitting head on box
    if (horizOverlap && prevTop >= b.y + b.h && top <= b.y + b.h) {
      y = b.y + b.h + h / 2;
      speedY = 0;
    }
  }
}


  // --- Horizontal collision handling + box pushing ---
  void handleHorizontalCollisions(ArrayList<float[]> walls, ArrayList<Box> boxes) {
    float futureX = x + speedX;

    // Walls & gates
    for (float[] wall : walls) {
      float wx = wall[0], wy = wall[1], ww = wall[2], wh = wall[3];
      boolean vertOverlap = y + h/2 > wy && y - h/2 < wy + wh;
      boolean horizOverlap = futureX + w/2 > wx && futureX - w/2 < wx + ww;
      if (vertOverlap && horizOverlap) {
        if (x < wx) futureX = wx - w/2 - 0.1;
        else futureX = wx + ww + w/2 + 0.1;
        speedX = 0;
      }
    }

    // Boxes
    for (Box b : boxes) {
      boolean vertOverlap = y + h/2 > b.y && y - h/2 < b.y + b.h;
      boolean willCollide = futureX + w/2 > b.x && futureX - w/2 < b.x + b.w;

      if (vertOverlap && willCollide) {
        float pushForce = speedX * 0.7;

        // Push right
        if (speedX > 0) {
          if (!b.isBlockedRight(walls, boxes)) {
            b.speedX += pushForce;
            futureX = b.x - w/2;
          } else {
            futureX = b.x - w/2;
            speedX = 0;
          }
        }

        // Push left
        else if (speedX < 0) {
          if (!b.isBlockedLeft(walls, boxes)) {
            b.speedX += pushForce;
            futureX = b.x + b.w + w/2;
          } else {
            futureX = b.x + b.w + w/2;
            speedX = 0;
          }
        }

        // Extra safety: prevent overlap
        if (futureX + w/2 > b.x && futureX - w/2 < b.x + b.w) {
          if (speedX > 0) futureX = b.x - w/2;
          else if (speedX < 0) futureX = b.x + b.w + w/2;
        }

        // Friction to stop shaking
        speedX *= 0.6;
      }
    }

    x = futureX;
  }

  // --- Draw ---
  void draw() {
    pushMatrix();
    translate(x, y);
    rotate(-angle);
    imageMode(CENTER);
    image(sprite, 0, 0, w, h);
    popMatrix();
  }

  // --- Controls ---
  void keyPressed(char k, int kCode) {
    if (k == 'a' || kCode == LEFT) leftPressed = true;
    if (k == 'd' || kCode == RIGHT) rightPressed = true;
    if ((k == ' ' || k == 'w' || kCode == UP) && onGround) speedY = jumpStrength;
  }

  void keyReleased(char k, int kCode) {
    if (k == 'a' || kCode == LEFT) leftPressed = false;
    if (k == 'd' || kCode == RIGHT) rightPressed = false;
  }

  // --- Reset ---
  void reset(float newX, float newY) {
    x = newX;
    y = newY;
    speedX = 0;
    speedY = 0;
    angle = 0;
    angularVelocity = 0;
    leftPressed = false;
    rightPressed = false;
  }
}
