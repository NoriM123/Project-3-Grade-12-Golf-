void mouseReleased() {
  if (mode == INTRO) {
    introClicks();
  } else if (mode == GAME) {
    gameClicks();
  } else if (mode == PAUSE) {
    pauseClicks();
  } else if (mode == GAMEWIN) {
    gamewinClicks();
  } else if (mode == GAMEOVER) {
    gameoverClicks();
  }
}

void click() {
  mouseReleased = false;
  if (mousePressed) wasPressed = true;
  if (wasPressed && mousePressed == false) {
    mouseReleased = true;
    wasPressed = false;
  }
}

void keyPressed() {
  if (pressedleft = true && keyCode == LEFT) {
    pressedleft=!pressedleft;
  } else if (pressedright = true && keyCode == RIGHT) {
    pressedright=!pressedright;
  } else if (pressedup = true && keyCode == UP) {
    pressedup=!pressedup;
  }
}

void keyReleased() {
  if (keyCode == LEFT && !pressedleft) {
    ball.addForce(-forceAmount*1.25, 0);
    pressedleft = true;
    forceAmount = 1000;
  } else if (keyCode == RIGHT && !pressedright) {
    ball.addForce(forceAmount1*1.25, 0);
    pressedright = true;
    forceAmount1 = 1000;
  } else if (keyCode == UP && !pressedup) {
    ball.addForce(0, -forceAmount2*2);
    pressedup = true;
    forceAmount2 = 1000;
  }
}
