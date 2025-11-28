import fisica.*;

color blue   = color(29, 178, 242);
color brown  = color(166, 120, 24);
color green  = color(74, 163, 57);
color red    = color(224, 80, 61);
color yellow = color(242, 215, 16);

int x = int(random(200, 300));
int mode;
final int INTRO = 0;
final int GAME = 1;
final int PAUSE = 2;
final int GAMEWIN = 3;
final int GAMEOVER = 4;
float forceAmount = 1000;
float forceAmount1 = 1000;
float forceAmount2 = 1000;
PFont myFont;
int lives = 15;

boolean pressedup, pressedleft, pressedright;

FCircle ball;

boolean mouseReleased, wasPressed;

FWorld world;
FPoly makenet;
FPoly makepl1;
FPoly makepl2;
FPoly makeoutside;
FPoly makeCourt;
FPoly makepl3;

void setup() {
  pressedleft = true;
  mode = 0;
  size(800, 800, P2D);
  Fisica.init(this);
  myFont = createFont("PLANK___.TTF", 100);
  textFont(myFont);
  makeWorld();
  world.setGravity(0, 900);
  makenet();
  makeCourt();
  makeoutside();
  makepl1();
  makepl2();
  makepl3();

  ball = new FCircle(20);
  ball.setPosition(width/2 - 320, height - 160);
  ;
  ball.setDensity(1);
  ball.setFill(255);
  ball.setRestitution(0.8);
  ball.setFriction(0.5);
  world.add(ball);
}

void draw() {
  background(blue);
  world.step();
  world.draw();

  if (mode == INTRO) {
    intro();
  } else if (mode == GAME) {
    game();
  } else if (mode == PAUSE) {
    pause();
  } else if (mode == GAMEWIN) {
    gamewin();
  } else if (mode == GAMEOVER) {
    gameover();
  } else {
    println("Mode Error" + mode);
  }
  fill(255, 255, 255, 220);
  noStroke();
  rect(x, 100, 50, 20, 25);
  rect(x+30, 110, 50, 20, 25);

  rect(x+100, 100-50, 70, 30, 25);
  rect(x+30+100, 110-50, 70, 40, 25);

  rect(x+30+400, 110-20, 70, 40, 25);
  rect(x+400, 100+20, 70, 30, 25);

  rect(x-200, 110+20, 60, 20, 25);
  rect(x+30-200, 100+40, 70, 30, 25);



  if (ball.getX() > width || ball.getY()>height || ball.getX() < 0 || ball.getY()<0) {
    world.remove(ball);
    ball = new FCircle(20);
    ball.setPosition(width/2 - 320, height - 160);
    ball.setDensity(1);
    ball.setFill(255);
    ball.setRestitution(0.8);
    ball.setFriction(0.5);
    world.add(ball);
    lives = lives -1;
  }

  if (ball.getX()>730-10 && ball.getX()<750+7 && ball.getY()>550 && ball.getY()<600) {
    world.remove(ball);
    ball = new FCircle(20);
    ball.setPosition(width/2 - 320, height - 500);
    ball.setDensity(1);
    ball.setFill(255);
    ball.setRestitution(0.8);
    ball.setFriction(0.5);
    world.add(ball);
  }

  if (ball.getX()>700-10 && ball.getX()<720+7 && ball.getY()>350 && ball.getY()<400) {
    world.remove(ball);
    mode = GAMEWIN;
  }
  
  if (lives <=0) {
   mode = GAMEOVER; 
  }


  if (!pressedleft && forceAmount<19000 && keyCode == LEFT) {
    forceAmount = forceAmount+200;
    println(forceAmount);
  }

  if (!pressedright && forceAmount1<19000 && keyCode == RIGHT) {
    forceAmount1 = forceAmount1+200;
    println(forceAmount1);
  }

  if (!pressedup && forceAmount2<19000 && keyCode == UP) {
    forceAmount2 = forceAmount2+200;
    println(forceAmount2);
  }
}


//------------------------------------------------------------------------------//


void makeWorld() {
  Fisica.init(this);
  world = new FWorld();
}
