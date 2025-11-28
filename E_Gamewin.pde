void gamewin() {
  background(blue);
  textAlign(CENTER);
  fill(green);
  textSize(75);
  text("Game Won!", width/2, height/2-42);

  textSize(21);
  text("Click to reset", width/2, height/2+7);
  textSize(70);

  fill(255);
  text("Game Won!", width/2, height/2-42);
  textSize(20);
  text("Click to reset", width/2, height/2+7);
  grass();
  pole();
}

void gamewinClicks() {
  if (mouseX>width/2-100 && mouseX<width/2+100 && mouseY>height/2-30 && mouseY<height/2+30) {
    mode = 0;
    setup();
    lives = 15;
  }
}
