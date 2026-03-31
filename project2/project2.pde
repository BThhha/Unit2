int t = 0;
float r = 0;
float d = 0;
int flick = 0;
int pulse = 0;
int angle = 0;

void setup() {
  size(400, 500);
}

void draw() {
  t = t + 1;
  
  angle = int(map(mouseX, 0, width, -30, 30));
  
  if (t % 20 < 10) {
    r = 255;
  } else {
    r = 100;
  }
  
  d = t / 300.0;
  if (d > 0.6) {
    d = 0.6;
  }
  
  flick = flick + 1;
  if (flick > 30) {
    flick = 0;
  }
  
  pulse = pulse + 1;
  if (pulse > 100) {
    pulse = 0;
  }
  
  background(80, 80, 90);
  
  fill(100, 95, 85);
  rect(30, 40, 340, 430);
  
  fill(60, 55, 45);
  rect(30, 410, 340, 60);
  
  fill(120, 115, 105);
  rect(150, 180, 100, 230);
  line(200, 180, 200, 410);
  
  fill(50, 50, 55);
  rect(55, 180, 35, 80);
  
  pushMatrix();
  translate(200, 42);
  rotate(radians(angle));
  
  fill(70, 70, 80);
  rect(-20, -12, 40, 25, 3);
  
  noFill();
  stroke(200, 200, 220);
  rect(-17, -9, 34, 19, 2);
  
  fill(r, 0, 0);
  ellipse(0, 0, 12, 12);
  fill(255, 200, 100);
  ellipse(0, 0, 6, 6);
  
  popMatrix();
  
  fill(r, 0, 0, 20);
  rect(30, 40, 340, 430);
  
  if (flick < 5) {
    fill(255, 0, 0, 80);
    rect(30, 40, 340, 430);
  }
  
  fill(200, 180, 160);
  rect(185, 350, 30, 50, 5);
  
  fill(220, 200, 180);
  ellipse(200, 340, 25, 28);
  
  fill(60, 40, 30);
  arc(200, 330, 28, 18, PI, TWO_PI);
  
  fill(255);
  ellipse(192, 338, 7, 7);
  ellipse(208, 338, 7, 7);
  
  // Pupils getting smaller (fear)
  float pupilSize = map(d, 0, 0.6, 5, 2);
  fill(0);
  ellipse(192, 338, pupilSize, pupilSize);
  ellipse(208, 338, pupilSize, pupilSize);
  
  stroke(60, 40, 30);
  strokeWeight(2);
  line(186, 330, 194, 332);
  line(214, 330, 206, 332);
  
  noFill();
  stroke(100, 60, 60);
  strokeWeight(2);
  arc(200, 348, 12, 6, 0, PI);
  
  fill(150, 200, 255, 150);
  ellipse(185, 330, 3, 5);
  ellipse(218, 328, 2, 4);
  
  stroke(200, 180, 160);
  strokeWeight(6);
  line(185, 360, 175, 380);
  line(215, 360, 225, 380);
  
  if (pulse < 20) {
    stroke(200, 0, 0, 50);
    strokeWeight(8);
    noFill();
    rect(10, 10, width - 20, height - 20);
  }
  
  fill(0, 0, 0, d * 200);
  rect(0, 0, width, height);
}
