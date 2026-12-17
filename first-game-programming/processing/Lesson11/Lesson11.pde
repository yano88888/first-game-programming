void setup() {
  size(640, 400, P3D);
}
void draw() {
  background(20, 37, 55);
  lights();
  translate(width / 2, height / 2, 0);
  rotateX(0.4f);
  rotateY(0.6f);
  noStroke();
  fill(103, 197, 238);
  box(130);
}
