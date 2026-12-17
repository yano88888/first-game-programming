float playerX = 400;
float enemyX = 400;
float enemyZ = -750;
ArrayList<PVector> bullets = new ArrayList<PVector>();
void setup() {
  size(800, 500, P3D);
}
void draw() {
  background(10, 18, 30);
  lights();
  if (keyPressed && keyCode == LEFT) playerX -= 5;
  if (keyPressed && keyCode == RIGHT) playerX += 5;
  playerX = constrain(playerX, 80, 720);
  enemyZ += 3;
  if (enemyZ > 80) {
    enemyX = random(90, 710);
    enemyZ = -750;
  }
  noStroke();
  pushMatrix();
  translate(enemyX, 300, enemyZ);
  fill(240, 85, 90);
  box(55, 45, 55);
  popMatrix();
  pushMatrix();
  translate(playerX, 300, 0);
  fill(90, 190, 240);
  box(50, 25, 65);
  popMatrix();
  for (int i = bullets.size() - 1; i >= 0; i--) {
    PVector b = bullets.get(i);
    b.z -= 12;
    if (b.z < -1000) {
      bullets.remove(i);
    } else {
      pushMatrix();
      translate(b.x, b.y, b.z);
      fill(140, 245, 255);
      box(5, 5, 25);
      popMatrix();
    }
  }
}
void keyPressed() {
  if (key == ' ') bullets.add(new PVector(playerX, 300, -35));
}
