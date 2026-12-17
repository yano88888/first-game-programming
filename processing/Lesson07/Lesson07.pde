float x = 30;
void setup() {
  size(640, 400);
  frameRate(60);
}
void draw() {
  background(20, 37, 55);
  x += 3;
  if (x > width + 30) x = -30;
  noStroke();
  fill(103, 197, 238);
  circle(x, 200, 60);
}
