// 第1段階：3Dの立方体を回す
float angle = 0;

void setup() {
  size(800, 500, P3D);
}

void draw() {
  background(15, 25, 40);
  lights();
  translate(width / 2, height / 2, 0);
  rotateX(angle);
  rotateY(angle);
  noStroke();
  fill(90, 180, 240);
  box(130);
  angle += 0.01f;
}
