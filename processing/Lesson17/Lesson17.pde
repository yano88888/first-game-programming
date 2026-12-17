// 第3段階：弾を発射して敵を撃つ最小構成
float playerX = 400;
float enemyX = 400;
float enemyZ = -750;
int score = 0;
int lives = 3;
boolean gameOver = false;
ArrayList<PVector> bullets = new ArrayList<PVector>();

void setup() {
  size(800, 500, P3D);
  textSize(20);
}

void draw() {
  background(10, 18, 30);
  lights();
  if (gameOver) {
    noLights();
    fill(255);
    text("GAME OVER - R: RETRY", 220, 220);
    text("SCORE: " + score, 220, 250);
    return;
  }
  if (keyPressed && keyCode == LEFT) playerX -= 5;
  if (keyPressed && keyCode == RIGHT) playerX += 5;
  playerX = constrain(playerX, 80, 720);

  // 敵は奥から手前へ進む。
  enemyZ += 3;
  if (enemyZ > 80) {
    lives--;
    resetEnemy();
    if (lives <= 0) {
      gameOver = true;
      return;
    }
  }

  // 後ろの要素から順に確認し、不要な弾を削除する。
  for (int i = bullets.size() - 1; i >= 0; i--) {
    PVector b = bullets.get(i);
    b.z -= 12;
    if (abs(b.x - enemyX) < 35 && abs(b.z - enemyZ) < 30) {
      score += 100;
      bullets.remove(i);
      resetEnemy();
    } else if (b.z < -1000) {
      bullets.remove(i);
    }
  }

  noStroke();
  pushMatrix();
  translate(playerX, 300, 0);
  fill(90, 190, 240);
  box(50, 25, 65);
  popMatrix();
  pushMatrix();
  translate(enemyX, 300, enemyZ);
  fill(240, 85, 90);
  box(55, 45, 55);
  popMatrix();
  for (PVector b : bullets) {
    pushMatrix();
    translate(b.x, b.y, b.z);
    fill(140, 245, 255);
    box(5, 5, 25);
    popMatrix();
  }
  noLights();
  fill(255);
  text("SCORE: " + score + "   LIFE: " + lives, 20, 32);
}

void keyPressed() {
  if (gameOver && (key == 'r' || key == 'R')) {
    score = 0;
    lives = 3;
    playerX = 400;
    bullets.clear();
    resetEnemy();
    gameOver = false;
  } else if (!gameOver && key == ' ') {
    bullets.add(new PVector(playerX, 300, -35));
  }
}

void resetEnemy() {
  enemyX = random(90, 710);
  enemyZ = -750;
}
