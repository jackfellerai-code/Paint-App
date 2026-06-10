// Paint App
// Jack Feller
// April 2026

PImage mango;
PImage cat;

color cRed    = #E63946;
color cOrange = #F4A261;
color cYellow = #E9C46A;
color cGreen  = #44AF69;
color cBlue   = #457B9D;
color cPurple = #9B5DE5;

color   selectedColor = cRed;
boolean mangoOn       = false;
boolean catOn         = false;

int   TOOLBAR_H = 140;
int   SLX1      = 460;
int   SLX2      = 580;
int   SLY       = 70;
float sliderX   = 460;
float thickness = 5;


void setup() {
  size(800, 600);
  background(255);
  mango = loadImage("mango.png");
  cat   = loadImage("cat.png");
}


void draw() {
  drawToolbar();
  drawIndicator();
}


void drawToolbar() {
  fill(30);
  noStroke();
  rect(0, 0, width, TOOLBAR_H);

  circleButton(cRed,    40,  45, 35);
  circleButton(cOrange, 90,  45, 35);
  circleButton(cYellow, 140, 45, 35);
  circleButton(cGreen,  190, 45, 35);
  circleButton(cBlue,   240, 45, 35);
  circleButton(cPurple, 290, 45, 35);

  stampButton(mango, mangoOn, 355, 10, 55, 55);
  stampButton(cat,   catOn,   420, 10, 55, 55);

  drawSlider();

  rectButton(color(70), 650, 20, 60, 30, "new");
  rectButton(color(70), 650, 60, 60, 30, "save");
  rectButton(color(70), 720, 20, 60, 30, "load");
}


void drawIndicator() {
  float t = map(sliderX, SLX1, SLX2, 1, 20);
  stroke(selectedColor);
  strokeWeight(t);
  noFill();
  rect(600, 15, 40, 40);

  strokeWeight(1);
  fill(selectedColor);
  noStroke();
  circle(620, 100, t * 2.5);
}


void drawSlider() {
  stroke(150);
  strokeWeight(3);
  line(SLX1, SLY, SLX2, SLY);

  boolean hover = dist(mouseX, mouseY, sliderX, SLY) < 14;

  if (hover) {
    fill(255, 220, 0);
    stroke(255);
  } else {
    fill(200);
    stroke(150);
  }
  strokeWeight(2);
  circle(sliderX, SLY, 24);
}


void circleButton(color c, int x, int y, int d) {
  boolean hover    = dist(mouseX, mouseY, x, y) < d / 2.0;
  boolean selected = (c == selectedColor);

  if (selected) {
    noFill();
    stroke(255);
    strokeWeight(3);
    circle(x, y, d + 10);
  }

  if (hover) {
    fill(red(c) + 40, green(c) + 40, blue(c) + 40);
    stroke(255);
    strokeWeight(2);
  } else {
    fill(c);
    stroke(80);
    strokeWeight(1);
  }
  circle(x, y, d);
}


void rectButton(color c, int x, int y, int w, int h, String label) {
  boolean hover = mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h;

  if (hover) {
    fill(red(c) + 60, green(c) + 60, blue(c) + 60);
    stroke(255);
    strokeWeight(2);
  } else {
    fill(c);
    stroke(120);
    strokeWeight(1);
  }
  rect(x, y, w, h, 5);

  fill(220);
  noStroke();
  textSize(11);
  textAlign(CENTER, CENTER);
  text(label, x + w/2, y + h/2);
}


void stampButton(PImage img, boolean isOn, int x, int y, int w, int h) {
  boolean hover = mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h;

  if (isOn) {
    stroke(255, 50, 50);
    strokeWeight(3);
  } else if (hover) {
    stroke(255, 220, 0);
    strokeWeight(3);
  } else {
    stroke(100);
    strokeWeight(1);
  }
  fill(60);
  rect(x, y, w, h, 4);

  if (img != null) {
    image(img, x+2, y+2, w-4, h-4);
  }

  if (isOn) {
    fill(255, 50, 50);
    noStroke();
    circle(x + w - 6, y + 6, 10);
  }
}


void mouseDragged() {
  if (mouseY < TOOLBAR_H && dist(mouseX, mouseY, sliderX, SLY) < 20) {
    sliderX = constrain(mouseX, SLX1, SLX2);
    return;
  }

  if (mouseY < TOOLBAR_H || pmouseY < TOOLBAR_H) return;

  thickness = map(sliderX, SLX1, SLX2, 1, 20);

  if (mangoOn) {
    image(mango, mouseX - thickness*2, mouseY - thickness*2, thickness*4, thickness*4);
  } else if (catOn) {
    image(cat, mouseX - thickness*2, mouseY - thickness*2, thickness*4, thickness*4);
  } else {
    stroke(selectedColor);
    strokeWeight(thickness);
    line(pmouseX, pmouseY, mouseX, mouseY);
  }
}


void mouseReleased() {
  if (hitCircle(40,  45, 35)) { selectedColor = cRed;    mangoOn = false; catOn = false; }
  if (hitCircle(90,  45, 35)) { selectedColor = cOrange; mangoOn = false; catOn = false; }
  if (hitCircle(140, 45, 35)) { selectedColor = cYellow; mangoOn = false; catOn = false; }
  if (hitCircle(190, 45, 35)) { selectedColor = cGreen;  mangoOn = false; catOn = false; }
  if (hitCircle(240, 45, 35)) { selectedColor = cBlue;   mangoOn = false; catOn = false; }
  if (hitCircle(290, 45, 35)) { selectedColor = cPurple; mangoOn = false; catOn = false; }

  if (hitRect(355, 10, 55, 55)) { mangoOn = !mangoOn; catOn = false; }
  if (hitRect(420, 10, 55, 55)) { catOn = !catOn; mangoOn = false; }

  if (hitRect(650, 20, 60, 30)) { newCanvas(); }
  if (hitRect(650, 60, 60, 30)) { save("painting.png"); }
  if (hitRect(720, 20, 60, 30)) { loadCanvas(); }
}


boolean hitCircle(int x, int y, int d) {
  return dist(mouseX, mouseY, x, y) < d / 2.0;
}

boolean hitRect(int x, int y, int w, int h) {
  return mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h;
}

void newCanvas() {
  fill(255);
  noStroke();
  rect(0, TOOLBAR_H, width, height - TOOLBAR_H);
}

void loadCanvas() {
  PImage saved = loadImage("painting.png");
  if (saved != null) {
    image(saved, 0, TOOLBAR_H);
  }
}
