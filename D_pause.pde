void pause() {
  background(blue);
  pausecontinuebutton();
  pausepanel();
}

void pauseClicks() {
  if (mouseX> width/2-90 && mouseX<width/2+90 && mouseY<height/2+25-62 && mouseY>height/2-25-62) {
    mode = 0;
    setup();
  }
  if (mouseX> width/2-90 && mouseX<width/2+90 && mouseY<height/2+25-7 && mouseY>height/2-25-7) {
    mode = 1;
  }
  if (mouseX> width/2-90 && mouseX<width/2+90 && mouseY<height/2+25+53 && mouseY>height/2-25+53) {
    mode = 1;
  }
}

void pausecontinuebutton() {
  fill(255);
  noStroke();
  triangle(15, 13, 15, 23, 25, 18);
}

void pausepanel() {
  fill(255);
  rect(width/2, height/2, 200, 200, 25);
  fill(green);
  rect(width/2, height/2-62, 180, 50, 20);
  rect(width/2, height/2-2, 180, 50, 20);
  rect(width/2, height/2+58, 180, 50, 20);
  fill(255);
  textSize(25);
  text("RESET", width/2, height/2-56);
  text("x", width/2, height/2+4);
  text("replay", width/2, height/2+64);
}
