void intro() {
  background(blue);
  textAlign(CENTER);
  fill(green);
  textSize(75);
  text("GOLF", width/2, height/2-42);
  
  textSize(21);
  text("Click to start", width/2, height/2+7);
  textSize(70);

  fill(255);
  text("GOLF", width/2, height/2-42);
  textSize(20);
  text("Click to start", width/2, height/2+7);
  grass();
  pole();
}

void introClicks() {
  if (mouseX>width/2-100 && mouseX<width/2+100 && mouseY>height/2-30 && mouseY<height/2+30) {
    mode = 1;
  }
}
