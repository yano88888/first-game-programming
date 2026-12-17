// 第2段階：XとYの値を変えて立体を操作する
float x = 400;
float y = 250;

void setup() {
  size(800, 500, P3D);
}

void draw() {
  background(15, 25, 40);
  lights();
  if (keyPressed) {
    if (keyCode == LEFT) x -= 4;
    if (keyCode == RIGHT) x += 4;
    if (keyCode == UP) y -= 4;
    if (keyCode == DOWN) y += 4;
  }
  x = constrain(x, 50, width - 50);
  y = constrain(y, 50, height - 50);
  pushMatrix();
  translate(x, y, 0);
  rotateY(0.35f);
  noStroke();
  fill(90, 180, 240);
  box(65, 35, 90);
  popMatrix();
}
