float playerX = 320;
float bulletX = 0;
float bulletY = 0;
boolean active = false;
float enemyX = 320;
int score = 0;
void setup() {
  size(640, 400);
  frameRate(60);
  textSize(18);
}
void keyPressed() {
  if (keyCode == LEFT) playerX -= 12;
  if (keyCode == RIGHT) playerX += 12;
  playerX = constrain(playerX, 20, 620);
  if (key == ' ' && !active) {
    bulletX = playerX;
    bulletY = 330;
    active = true;
  }
}
void draw() {
  if (active) {
    bulletY -= 5;
    if (abs(bulletX - enemyX) < 24 && abs(bulletY - 70) < 20) {
      score += 100;
      active = false;
      enemyX = random(40, 600);
    } else if (bulletY < 0) {
      active = false;
    }
  }
  background(20, 37, 55);
  noStroke();
  fill(103, 197, 238);
  rect(playerX - 20, 330, 40, 30);
  fill(239, 109, 120);
  rect(enemyX - 20, 55, 40, 30);
  if (active) {
    fill(225, 251, 255);
    rect(bulletX - 3, bulletY - 8, 6, 16);
  }
  fill(255);
  text("SCORE: " + score, 15, 25);
}
