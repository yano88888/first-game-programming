void setup() {
  int lives = 0;
  String message;
  if (lives <= 0) {
    message = "GAME OVER";
  } else {
    message = "PLAYING";
  }
  println(message);
}
