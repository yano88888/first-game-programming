int addPoints(int current, int points) {
  return current + points;
}
void setup() {
  int score = addPoints(100, 50);
  println("SCORE: " + score);
}
