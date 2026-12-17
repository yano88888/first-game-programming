float x = 320;
void setup() {
  size(640, 400);
}
void draw() {
  background(20, 37, 55);
  noStroke();
  fill(103, 197, 238);
  rect(x - 20, 330, 40, 30);
}
void keyPressed() {
  if (keyCode == LEFT) x -= 12;
  if (keyCode == RIGHT) x += 12;
  x = constrain(x, 20, 620);
}
