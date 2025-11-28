void gameover() {
  background(blue);
  textAlign(CENTER);
  fill(green);
  textSize(75);
  text("Game Lost!", width/2, height/2-42);

  textSize(21);
  text("Click to reset", width/2, height/2+7);
  textSize(70);

  fill(255);
  text("Game Lost!", width/2, height/2-42);
  textSize(20);
  text("Click to reset", width/2, height/2+7);
  grass();
  pole();
}

void gameoverClicks() {
  if (mouseX>width/2-100 && mouseX<width/2+100 && mouseY>height/2-30 && mouseY<height/2+30) {
    mode = 0;
    setup();
    lives = 15;
  }
}

void grass() {
  rectMode(CENTER);
  noStroke();
  fill(green);
  rect(width/2, height, width, 300);
}

void pole() {
  fill(255);
  rect(width-140, height-190, 15, 150);
  fill(red);
  triangle(652.5, 525, 652.5, 555, 697.5, 545);
  fill(255);
  circle(width/2 - 100, height-115, 8);
}
