// ================================
// Player Class
// ================================
class Player {
  float x, y;
  float w = 40;
  float h = 40;
  float prevY;
  
  float speedX = 0; // Add horizontal speed for rolling
  float speedY = 0;
  float gravity = 0.8;
  float moveSpeed = 4;
  float jumpStrength = -13;
  
  float angle = 0; // Rotation angle
  float angularVelocity = 0; // Rotation speed
  float friction = 0.92; // Rolling friction
  float angularFriction = 0.98; // Rotation slowdown
  
  boolean leftPressed = false;
  boolean rightPressed = false;
  boolean onGround = false;
  
  Player(float x, float y) {
    this.x = x;
    this.y = y;
    this.prevY = y;
  }
  
  void update(ArrayList<float[]> platforms, ArrayList<float[]> walls, ArrayList<Box> boxes) {
    prevY = y;
    
    // Apply gravity
    speedY += gravity;
    speedY = min(speedY, 20);
    y += speedY;
    
    // Platform collision
    onGround = false;
    float ballLeft = x - w/2;
    float ballRight = x + w/2;
    float ballBottom = y + h/2;
    float prevBallBottom = prevY + h/2;
    
    for (float[] p : platforms) {
      float px = p[0], py = p[1], pw = p[2], ph = p[3];
      boolean horizontallyOverlapping = ballRight > px && ballLeft < px + pw;
      
      if (horizontallyOverlapping && prevBallBottom <= py && ballBottom >= py) {
        y = py - h/2;
        speedY = 0;
        onGround = true;
      }
    }
    
    // Collision with boxes (standing on them)
    for (Box b : boxes) {
      boolean horizontallyOver = ballRight > b.x && ballLeft < b.x + b.w;
      if (horizontallyOver && prevBallBottom <= b.y && ballBottom >= b.y) {
        y = b.y - h/2;
        speedY = 0;
        onGround = true;
      }
    }
    
    // Wall collision
    for (float[] wall : walls) {
      float wx = wall[0], wy = wall[1], ww = wall[2], wh = wall[3];
      boolean overlappingVertically = y + h/2 > wy && y - h/2 < wy + wh;
      boolean overlappingHorizontally = x + w/2 > wx && x - w/2 < wx + ww;
      if (overlappingVertically && overlappingHorizontally) {
        if (x < wx) x = wx - w/2;
        else x = wx + ww + w/2;
        speedX *= -0.3; // Bounce off wall
      }
    }
    
    // Horizontal movement - add to speedX instead of moving directly
    if (leftPressed) speedX -= 0.5;
    if (rightPressed) speedX += 0.5;
    
    // Cap speed
    speedX = constrain(speedX, -moveSpeed, moveSpeed);
    
    // Apply horizontal movement
    x += speedX;
    
    // Apply friction and rolling
    if (onGround) {
      speedX *= friction;
      // Convert horizontal speed to rotation
      angularVelocity = -speedX / (w / 2);
    } else {
      // In air
      speedX *= 0.99;
      angularVelocity *= angularFriction;
    }
    
    // Update rotation
    angle += angularVelocity;
    
    // Push boxes
    for (Box b : boxes) {
      boolean touching = x + w/2 > b.x && 
                         x - w/2 < b.x + b.w &&
                         y + h/2 > b.y &&
                         y - h/2 < b.y + b.h;
      
      if (touching) {
        if (leftPressed) b.speedX = -moveSpeed;
        if (rightPressed) b.speedX = moveSpeed;
        
        // Stop player inside box
        if (x < b.x) x = b.x - w/2;
        if (x > b.x + b.w) x = b.x + b.w + w/2;
      }
    }
  }
  
  void draw() {
    pushMatrix();
    translate(x, y);
    rotate(angle);
    
    fill(255, 0, 0);
    ellipse(0, 0, w, h);
    
    // Draw line to show rotation
 
    popMatrix();
  }
  
  void keyPressed(char k, int kCode) {
    if (k == 'a' || kCode == LEFT) leftPressed = true;
    if (k == 'd' || kCode == RIGHT) rightPressed = true;
    if ((k == ' ' ||k == 'w' || kCode == UP) && onGround) speedY = jumpStrength;
  }
  
  void keyReleased(char k, int kCode) {
    if (k == 'a' || kCode == LEFT) leftPressed = false;
    if (k == 'd' || kCode == RIGHT) rightPressed = false;
  }
  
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
