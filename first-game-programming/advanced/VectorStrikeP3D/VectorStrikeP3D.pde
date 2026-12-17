// VECTOR STRIKE / Processing 4 Java mode / P3D
// 外部素材・追加ライブラリ不要。座標は X=左右、Y=上下、Z=奥行き。
final float PLAYER_Z = 100;
final float FAR_Z = -2100;
final float FIELD_X = 310, FIELD_Y = 165;
final int READY=0, PLAY=1, PAUSE=2, OVER=3;
int state = READY, score=0, best=0, life=5, wave=1, kills=0, combo=0;
float px=0, py=0, bank=0, tilt=0, fireWait=0, spawnWait=0, hurt=0, shake=0, clock=0;
int lastTime;
boolean[] keys = new boolean[512];
ArrayList<Bullet> shots = new ArrayList<Bullet>();
ArrayList<Bullet> hostile = new ArrayList<Bullet>();
ArrayList<Enemy> enemies = new ArrayList<Enemy>();
ArrayList<Spark> sparks = new ArrayList<Spark>();
PVector[] stars = new PVector[340];
PFont hudFont;

void setup() {
  size(960, 600, P3D);
  smooth(4);
  frameRate(60);
  surface.setTitle("VECTOR STRIKE | Processing P3D");
  hudFont = createFont("SansSerif", 24, true);
  textFont(hudFont);
  sphereDetail(18);
  for (int i=0; i<stars.length; i++) stars[i] = new PVector(random(-1800,1800), random(-1100,1100), random(-3100,300));
  lastTime = millis();
}

void draw() {
  int now=millis();
  float dt=constrain((now-lastTime)/1000.0f, 0, 0.05f);
  lastTime=now;
  if (!focused) { java.util.Arrays.fill(keys,false); if (state==PLAY) state=PAUSE; }
  if (state==PLAY) updateGame(dt);
  if (state!=PAUSE) {
    clock+=dt;
    for (PVector s:stars) { s.z+=dt*(state==PLAY?200:65); if (s.z>350) {s.z=-3100; s.x=random(-1800,1800); s.y=random(-1100,1100);} }
    updateSparks(dt);
  }
  renderWorld();
  renderHUD();
}

void resetGame() {
  score=0; life=5; wave=1; kills=0; combo=0;
  px=0; py=0; bank=0; tilt=0; hurt=0; shake=0;
  fireWait=0; spawnWait=0.45f;
  shots.clear(); hostile.clear(); enemies.clear(); sparks.clear();
  state=PLAY;
}

boolean held(int k) { return k>=0 && k<keys.length && keys[k]; }
void keyPressed() {
  int k=keyCode;
  boolean fresh=!held(k);
  if (k>=0 && k<keys.length) keys[k]=true;
  if (!fresh) return;
  if (k==ENTER || k==RETURN) {
    if (state==READY || state==OVER) resetGame();
    else if (state==PAUSE) state=PLAY;
  }
  if (key=='p' || key=='P') { if (state==PLAY) state=PAUSE; else if (state==PAUSE) state=PLAY; }
  if (key=='r' || key=='R') { if (state==OVER) resetGame(); }
}
void keyReleased() { if (keyCode>=0 && keyCode<keys.length) keys[keyCode]=false; }

void updateGame(float dt) {
  float dx=(held(RIGHT)||held('D')?1:0)-(held(LEFT)||held('A')?1:0);
  float dy=(held(DOWN)||held('S')?1:0)-(held(UP)||held('W')?1:0);
  if (dx!=0 && dy!=0) {dx*=0.7071f;dy*=0.7071f;}
  px=constrain(px+dx*330*dt,-FIELD_X,FIELD_X);
  py=constrain(py+dy*330*dt,-FIELD_Y,FIELD_Y);
  bank=lerp(bank,dx*0.45f,min(1,dt*10));
  tilt=lerp(tilt,-dy*0.19f,min(1,dt*10));
  hurt=max(0,hurt-dt); shake=max(0,shake-dt*3);
  fireWait-=dt;
  if (held(32) && fireWait<=0) {
    shots.add(new Bullet(px-19,py,PLAYER_Z-35,0,0,-1650));
    shots.add(new Bullet(px+19,py,PLAYER_Z-35,0,0,-1650));
    fireWait=0.15f;
  }
  wave=1+kills/10;
  spawnWait-=dt;
  if (spawnWait<=0) {
    enemies.add(new Enemy());
    spawnWait=max(0.38f,1.05f-wave*0.07f);
  }
  for (Enemy e:enemies) e.update(dt);
  for (int i=shots.size()-1; i>=0; i--) {
    Bullet b=shots.get(i); b.update(dt);
    boolean hit=false;
    for (int j=enemies.size()-1; j>=0; j--) {
      Enemy e=enemies.get(j);
      // Zの移動区間を調べ、高速な弾が敵をすり抜けにくくする。
      if (abs(b.x-e.x)<e.radius && abs(b.y-e.y)<e.radius && crosses(b.oldZ-e.oldZ,b.z-e.z,e.radius)) {
        e.hp--; hit=true; burst(b.x,b.y,e.z,color(100,235,255),6);
        if (e.hp<=0) {
          burst(e.x,e.y,e.z,color(255,125,52),35);
          enemies.remove(j); kills++; combo++; score+=100+min(combo,10)*10; best=max(best,score);
        }
        break;
      }
    }
    if (hit || b.z<FAR_Z-450) shots.remove(i);
  }
  for (int i=enemies.size()-1; i>=0; i--) {
    Enemy e=enemies.get(i);
    if (e.z>=PLAYER_Z-e.radius && e.oldZ<PLAYER_Z-e.radius) {
      if (dist(px,py,e.x,e.y)<e.radius+34) { damage(); burst(e.x,e.y,e.z,color(255,100,65),24); enemies.remove(i); continue; }
    }
    if (e.z>PLAYER_Z+110) { enemies.remove(i); combo=0; }
  }
  for (int i=hostile.size()-1; i>=0; i--) {
    Bullet b=hostile.get(i); b.update(dt);
    if (crosses(b.oldZ-PLAYER_Z,b.z-PLAYER_Z,20) && dist(b.x,b.y,px,py)<32) { damage(); hostile.remove(i); }
    else if (b.z>PLAYER_Z+230 || abs(b.x)>950 || abs(b.y)>650) hostile.remove(i);
  }
  if (life<=0) state=OVER;
}
boolean crosses(float a,float b,float r) {return min(a,b)<=r && max(a,b)>=-r;}
void damage() {
  if (hurt>0 || life<=0) return;
  life--; combo=0; hurt=1.3f; shake=1;
  burst(px,py,PLAYER_Z,color(255,95,70),30);
}

class Bullet {
  float x,y,z,oldZ,vx,vy,vz;
  Bullet(float x,float y,float z,float vx,float vy,float vz) {this.x=x;this.y=y;this.z=z;this.oldZ=z;this.vx=vx;this.vy=vy;this.vz=vz;}
  void update(float dt) {oldZ=z;x+=vx*dt;y+=vy*dt;z+=vz*dt;}
}
class Enemy {
  float x,y,z,oldZ,baseX,baseY,phase,speed,radius,age=0,fire;
  int hp; boolean heavy;
  Enemy() {
    baseX=random(-FIELD_X+30,FIELD_X-30);baseY=random(-FIELD_Y+25,FIELD_Y-25);
    x=baseX;y=baseY;z=FAR_Z;oldZ=z;phase=random(TWO_PI);
    heavy=wave>=2 && random(1)<0.26f; hp=heavy?3:1;radius=heavy?49:35;
    speed=min(810,370+wave*32)+(heavy?-65:random(0,90)); fire=random(0.8f,1.8f);
  }
  void update(float dt) {
    age+=dt;oldZ=z;z+=speed*dt;
    x=constrain(baseX+sin(age*1.9f+phase)*72,-FIELD_X,FIELD_X);
    y=constrain(baseY+cos(age*1.4f+phase)*28,-FIELD_Y,FIELD_Y);
    fire-=dt;
    if (fire<=0 && z>-1250 && z<-180) {
      float travel=(PLAYER_Z-z)/850.0f;
      hostile.add(new Bullet(x,y,z+28,(px-x)/travel,(py-y)/travel,850));
      fire=random(1.8f,3.3f);
    }
  }
}
class Spark {
  PVector p,v; float ttl,initial; int tint;
  Spark(float x,float y,float z,int c) {
    p=new PVector(x,y,z);v=PVector.random3D().mult(random(55,300));ttl=random(0.25f,0.7f);initial=ttl;tint=c;
  }
}
void burst(float x,float y,float z,int c,int count) {
  for (int i=0;i<count && sparks.size()<650;i++) sparks.add(new Spark(x,y,z,c));
}
void updateSparks(float dt) {
  for(int i=sparks.size()-1;i>=0;i--) {
    Spark s=sparks.get(i);s.ttl-=dt;
    if(s.ttl<=0) sparks.remove(i); else s.p.add(PVector.mult(s.v,dt));
  }
}

void renderWorld() {
  background(5,9,22);
  hint(ENABLE_DEPTH_TEST);
  perspective(PI/3.0f,(float)width/height,5,7000);
  float jx=state==PLAY?sin(clock*91)*shake*8:0;
  float jy=state==PLAY?cos(clock*79)*shake*6:0;
  camera(jx,jy,650,jx,jy,-300,0,1,0);
  noLights();
  strokeWeight(1.5f);
  for (PVector s:stars) {
    stroke(125,167,210,180);line(s.x,s.y,s.z,s.x,s.y,s.z-(state==PLAY?45:12));
  }
  // 遠方の惑星とリング
  ambientLight(70,83,115);
  directionalLight(180,200,255,-0.5f,0.6f,-1);
  pushMatrix();translate(850,-510,-2750);noStroke();fill(39,80,133);sphere(290);
  rotateX(1.07f);rotateY(-0.32f);noFill();stroke(105,157,196,125);strokeWeight(2);
  for(int i=0;i<6;i++) ellipse(0,0,740+i*20,740+i*20);
  popMatrix();
  noLights();
  // 奥行きを感じる航路ガイド
  stroke(30,85,118,110);strokeWeight(1);
  for(int k=-3;k<=3;k++) line(k*150,245,-2600,k*150,245,240);
  for(int k=0;k<19;k++) {float z=-2600+(k*160+clock*160)%3040;line(-450,245,z,450,245,z);}
  ambientLight(105,115,139);
  directionalLight(200,223,255,-0.5f,0.5f,-1);
  directionalLight(70,135,210,0.7f,-0.2f,0.8f);
  for (Enemy e:enemies) {
    pushMatrix();translate(e.x,e.y,e.z);rotateY(PI);rotateZ(sin(e.age*1.9f+e.phase)*0.34f);if(e.heavy) scale(1.35f);
    drawShip(true,e.heavy);popMatrix();
  }
  if (state!=OVER && (hurt<=0 || int(hurt*13)%2==0)) {
    pushMatrix();translate(px,py,PLAYER_Z);rotateZ(bank);rotateX(tilt);drawShip(false,false);popMatrix();
  }
  noLights();noStroke();
  for(Bullet b:shots) drawBolt(b,color(91,237,255));
  for(Bullet b:hostile) drawBolt(b,color(255,87,100));
  strokeWeight(3);
  for(Spark s:sparks) {stroke(s.tint,255*s.ttl/s.initial);point(s.p.x,s.p.y,s.p.z);}
}
void drawBolt(Bullet b,int c) {
  pushMatrix();translate(b.x,b.y,b.z);noStroke();fill(c);box(4,4,b.vz<0?45:28);fill(245,250,255);box(2,2,18);popMatrix();
}
// 立体の三角形を組み合わせ、外部モデルを使わず機体を作る。
void drawShip(boolean enemy,boolean heavy) {
  int main=enemy?color(211,66,78):color(126,188,224);
  int dark=enemy?color(95,34,53):color(39,76,111);
  int accent=enemy?color(255,140,61):color(87,229,255);
  noStroke();
  // 機首は -Z、後部は +Z。
  fill(main);beginShape(TRIANGLES);
  vertex(0,-8,-54);vertex(-15,7,25);vertex(0,-15,22);
  vertex(0,-8,-54);vertex(0,-15,22);vertex(15,7,25);
  vertex(0,-8,-54);vertex(15,7,25);vertex(-15,7,25);
  vertex(-15,7,25);vertex(15,7,25);vertex(0,-15,22);endShape();
  for(int side=-1;side<=1;side+=2) {
    fill(main);beginShape(TRIANGLES);
    vertex(side*8,0,-22);vertex(side*51,4,24);vertex(side*11,-4,17);
    vertex(side*8,0,-22);vertex(side*11,5,17);vertex(side*51,4,24);
    vertex(side*11,-4,17);vertex(side*51,4,24);vertex(side*11,5,17);endShape();
    fill(dark);pushMatrix();translate(side*19,3,22);box(11,12,35);popMatrix();
    fill(accent);pushMatrix();translate(side*19,3,41);box(7,8,4);popMatrix();
    fill(heavy?color(255,170,67):main);pushMatrix();translate(side*35,1,15);box(5,5,25);popMatrix();
    if (!enemy) {fill(60,175,240,185);pushMatrix();translate(side*19,3,48+sin(clock*23)*3);box(5,5,12+sin(clock*23)*4);popMatrix();}
  }
  fill(dark);pushMatrix();translate(0,-10,-4);box(13,6,23);popMatrix();
  fill(accent);pushMatrix();translate(0,-13,-6);box(8,3,14);popMatrix();
}
void renderHUD() {
  // 3D描画を終え、標準カメラで画面上に2Dの情報を重ねる。
  hint(DISABLE_DEPTH_TEST);camera();perspective();noLights();noStroke();
  fill(5,12,24,220);rect(0,0,width,72);rect(0,height-36,width,36);
  textAlign(LEFT,TOP);fill(118,171,204);textSize(11);text("SCORE",24,10);text("BEST",230,10);text("HULL",width-205,10);
  fill(235,249,255);textSize(25);text(nf(score,6),24,25);text(nf(best,6),230,25);
  textAlign(CENTER,TOP);textSize(14);fill(118,171,204);text("SECTOR",width/2,12);fill(228,245,255);textSize(24);text(nf(wave,2),width/2,27);
  for(int i=0;i<5;i++){fill(i<life?color(74,218,239):color(37,55,75));rect(width-205+i*35,31,29,12,2);}
  fill(113,151,180);textSize(11);textAlign(LEFT,CENTER);text("WASD / ARROWS   MOVE       SPACE   FIRE       P   PAUSE",24,height-18);
  textAlign(RIGHT,CENTER);text("COMBO  x"+combo,width-24,height-18);
  if (state!=PLAY) {
    fill(4,8,18,210);rect(0,72,width,height-108);
    textAlign(CENTER,CENTER);fill(99,217,247);textSize(13);text("P R O C E S S I N G   /   P 3 D",width/2,height/2-102);
    fill(239,248,255);textSize(50);text(state==READY?"VECTOR STRIKE":state==PAUSE?"PAUSED":"MISSION OVER",width/2,height/2-37);
    fill(147,181,208);textSize(17);text(state==READY?"Defend the sector. Destroy incoming fighters.":state==PAUSE?"Press P or ENTER to resume":"FINAL SCORE   "+score,width/2,height/2+23);
    if(state!=PAUSE) {fill(21,62,86);rect(width/2-125,height/2+62,250,43,5);fill(190,241,255);textSize(15);text(state==READY?"PRESS ENTER TO START":"PRESS ENTER TO RETRY",width/2,height/2+83);}
  }
  hint(ENABLE_DEPTH_TEST);
}
