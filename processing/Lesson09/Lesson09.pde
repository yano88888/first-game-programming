int[] enemyX = {100, 320, 540};
void setup() {
  size(640, 400);
  background(20, 37, 55);
  noStroke();
  fill(239, 109, 120);
  for (int i = 0; i < enemyX.length; i++) {
    rect(enemyX[i] - 20, 60, 40, 30);
  }
}
