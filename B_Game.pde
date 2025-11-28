void game() {
  background(blue);
  pole1();
  pole2();
  world.step();
  world.draw();
  pausebutton();
  maptt();
  fill(255);
  textAlign(CENTER);
  textSize(20);
  text(lives,width - 25, 20);
}

void gameClicks() {
  if (dist(18, 18, mouseX, mouseY) < 10) {
    mode = PAUSE;
  }
}

void pole1() {
  fill(255);
  rectMode(CENTER);
  rect(730, height - 200, 10, 100);
  fill(red);
  triangle(730-6, height-200-55, 730-6, height-200-40, 730+30, height-200-47.5);
}

void pole2() {
  fill(255);
  rectMode(CENTER);
  rect(690, height - 400, 10, 100);
  fill(red);
  triangle(690-6, height-400-55, 690-6, height-400-40, 690+30, height-400-47.5);
}


void maptt() {
  float w = map(forceAmount, 1000, 19000, 0, 197);
  rectMode(CENTER);
  strokeWeight(3);
  stroke(0);
  fill(255);
  rect(width-125, height - 30, 200, 15);
  rectMode(CORNER);
  noStroke();
  fill(green);
  rect(width-125-100+0.9555, height -30-6, w, 12);

  float a = map(forceAmount1, 1000, 19000, 0, 197);
  rectMode(CENTER);
  strokeWeight(3);
  stroke(0);
  fill(255);
  rect(width-125, height-30-30, 200, 15);
  rectMode(CORNER);
  noStroke();
  fill(green);
  rect(width-125-100+0.9555, height-30-30-6, a, 12);

  float b = map(forceAmount2, 1000, 19000, 0, 197);
  rectMode(CENTER);
  strokeWeight(3);
  stroke(0);
  fill(255);
  rect(width-125, height-30-30-30, 200, 15);
  rectMode(CORNER);
  noStroke();
  fill(green);
  rect(width-125-100+0.9555, height-30-6-60, b, 12);
}

void makenet() {
  makenet = new FPoly();

  makenet.vertex(175, height - 100);
  makenet.vertex(470, height - 50);
  makenet.vertex(470, height+2);
  makenet.vertex(175, height+2);


  makenet.setStatic(true);
  makenet.setFillColor(brown);
  makenet.setStrokeWeight(3);
  makenet.setFriction(1);

  world.add(makenet);
}

void makeoutside() {
  makeoutside = new FPoly();

  makeoutside.vertex(500, height - 155);
  makeoutside.vertex(750, height - 205);
  makeoutside.vertex(750, height + 2);
  makeoutside.vertex(500, height + 2);

  makeoutside.setFillColor(green);
  makeoutside.setStatic(true);
  makeoutside.setStrokeWeight(3);
  makeoutside.setFriction(1);

  world.add(makeoutside);
}

void makepl1() {
  makepl1 = new FPoly();
  
  makepl1.vertex(-2, 500);
  makepl1.vertex(200, 500);
  makepl1.vertex(175, 520);
  makepl1.vertex(-2, 550);
  
  makepl1.setFillColor(brown);
  makepl1.setStatic(true);
  makepl1.setStrokeWeight(3);
  makepl1.setFriction(1);
  
  world.add(makepl1);
}

void makepl3() {
  makepl3 = new FPoly();
  
  makepl3.vertex(420, 390);
  makepl3.vertex(700, 410);
  makepl3.vertex(700, 450);
  makepl3.vertex(500, 460);
  
  makepl3.setFillColor(brown);
  makepl3.setStatic(true);
  makepl3.setStrokeWeight(3);
  makepl3.setFriction(1);
  
  world.add(makepl3);
}

void makepl2() {
  makepl2 = new FPoly();
  makepl2.vertex(250, 470);
  makepl2.vertex(325, 470);
  makepl2.vertex(325, 480);
  makepl2.vertex(300, 490);
  
  makepl2.setFillColor(green);
  makepl2.setStatic(true);
  makepl2.setStrokeWeight(3);
  makepl2.setFriction(1);
  
  world.add(makepl2);
}

void makeCourt() {
  makeCourt = new FPoly();
  strokeWeight(3);
  makeCourt.vertex(-2, height-80);
  makeCourt.vertex(100, height-80);
  makeCourt.vertex(100, height+2);
  makeCourt.vertex(-2, height+2);


  makeCourt.setStatic(true);
  makeCourt.setFillColor(green);
  makeCourt.setStrokeWeight(3);
  makeCourt.setFriction(1);

  world.add(makeCourt);
}

void pausebutton() {
  fill(255);
  noStroke();
  rect(17, 18, 3, 10, 5);
  rect(23, 18, 3, 10, 5);
}
