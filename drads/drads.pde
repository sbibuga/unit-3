// koloarz
color colour = #FFCCAA;
color colourDim = #CCA388;
color colourExtraDim = #997A66;
color colourDark = #665244;
color colourPale = #FFE0CC;
color colourExtraPale = #FFF0E6;

// colour vairable
color selectedColour;

float brushSize;

float sizeX;

float psizeX;
PImage yeet;
PImage realPowder;
int stamp1;
int stamp2;
int drawing;

// sybau :wilted_rose:
void setup() {
  background(255);
  size(1000,800);
  selectedColour = colour;
  brushSize = 5;
  sizeX = 416.07;
  psizeX = 416.07;
  yeet = loadImage("yeet.png");
  realPowder = loadImage("real powder.jpg");
  stamp1 = 0;
  stamp2 = 0;
  drawing = 1;
}

// drawb
void draw() {
  strokeWeight(5);
  
  // ui background
  fill(130);
  noStroke();
  rect(0,0,170,800);
  rect(0,0,1000,90);
  stroke(0);
  line(170,90,170,800);
  line(170,90,1000,90);
  
  // stamp tactiles and indicator
  joe(160,12);
  joe(240,12);
  
  // size slider
  strokeWeight(brushSize);
  stroke(0);
  line(370,45,800,45);
  fill(0);
  circle(sizeX,45,30);
  strokeWeight(5);
  
  // stamp buttons
  image(yeet,240,12,70,70);
  image(realPowder,160,12,70,70);
  
  // colour buttons
  biden(85,150,40);
  fill(colour);
  circle(85,150,80);
  
  biden(85,260,40);
  fill(colourDim);
  circle(85,260,80);
  
  biden(85,370,40);
  fill(colourExtraDim);
  circle(85,370,80);
  
  biden(85,480,40);
  fill(colourDark);
  circle(85,480,80);
  
  biden(85,590,40);
  fill(colourPale);
  circle(85,590,80);
  
  biden(85,700,40);
  fill(colourExtraPale);
  circle(85,700,80);
}



// start biden
void biden (int x, int y, int r) {
  if (dist(x,y,mouseX,mouseY) < r) {
    stroke(170);
  } else {
    stroke(0);
  }
} // end biden

// drag
void mouseDragged() {
  stroke(selectedColour);
  strokeWeight(brushSize);
  if (pmouseX > 170) {
    if (pmouseY > 90 && drawing == 1) {
      line(pmouseX,pmouseY,mouseX,mouseY);
    }
  }
  // size changer
  if (mouseY >= 30 && mouseY <= 60) {
    if (mouseX >= 370 && mouseX <= 800) {
      sizeX = mouseX;
    }
  }
}

// release
void mouseReleased() {
  // size changer
  if (mouseY >= 30 && mouseY <= 60) {
    if (mouseX >= 370 && mouseX <= 800) {
      sizeX = mouseX;
      brushSize = map(sizeX, 370,800,2,30);
      psizeX = sizeX;
    } else if (mouseX < 370 && mouseX > 310) {
      sizeX = 370;
      psizeX = sizeX;
      brushSize = map(sizeX, 370,800,2,30);
    } else if (mouseX > 800) {
      sizeX = 800;
      psizeX = sizeX;
      brushSize = map(sizeX, 370,800,2,30);
    }
  } else {
    sizeX = psizeX;
    brushSize = map(sizeX, 370,800,2,30);
  }
}

// mouse press
void mousePressed() {
  
  // stamp buttons
  if (mouseX >= 240 && mouseX <= 310 && mouseY >= 12 && mouseY <= 82) {
    if (stamp1 == 0) {
      stamp1 = 1;
      stamp2 = 0;
      drawing = 0;
    } else if (stamp1 == 1) {
      stamp1 = 0;
      drawing = 1;
    }
  } else if (mouseX >= 160 && mouseX <= 230 && mouseY >= 12 && mouseY <= 82) {
    if (stamp2 == 0) {
      stamp2 = 1;
      stamp1 = 0;
      drawing = 0;
    } else if (stamp2 == 1) {
      stamp2 = 0;
      drawing = 1;
    }
  }
  
  // colour selection
  if (dist(85,150,mouseX,mouseY) < 40) {
    selectedColour = colour;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  if (dist(85,260,mouseX,mouseY) < 40) {
    selectedColour = colourDim;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  if (dist(85,370,mouseX,mouseY) < 40) {
    selectedColour = colourExtraDim;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  if (dist(85,480,mouseX,mouseY) < 40) {
    selectedColour = colourDark;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  if (dist(85,590,mouseX,mouseY) < 40) {
    selectedColour = colourPale;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  if (dist(85,700,mouseX,mouseY) < 40) {
    selectedColour = colourExtraPale;
    stamp1 = 0;
    stamp2 = 0;
    drawing = 1;
  } else {
    stroke(0);
  }
  
  // stamp placing
  if (stamp1 == 1 && stamp2 == 0 && mouseX > 170 && mouseY > 90) {
    image(yeet,mouseX-brushSize*5,mouseY-brushSize*5,brushSize*10,brushSize*10);
  } else if (stamp2 == 1 && stamp1 == 0 && mouseX > 170 && mouseY > 90) {
    image(realPowder,mouseX-brushSize*5,mouseY-brushSize*5,brushSize*10,brushSize*10);
  }
}

// key released
void keyReleased() {
  
  // clear canvas
  if (key == 'c') {
    fill(255);
    noStroke();
    rect(170,90,830,710);
  }
  
  // save
  if (key == 's') {
    selectOutput("Choose a name for your new image file", "saveImage");
  }
  
  // load
  if (key == 'l') {
    selectInput("Choose an image to load", "openImage");
  }
}

// joe
void joe(int x,int y) {
  if (stamp1 == 1) {
    fill(0,255,0);
    noStroke();
    rect(234,6,82,82);
  } else if (stamp2 == 1) {
    fill(0,255,0);
    noStroke();
    rect(154,6,82,82);
  }
  if (mouseX >= x && mouseX <= x+70 && mouseY >= y && mouseY <= y+70) {
    fill(170);
  } else {
    fill(0);
  }
  noStroke();
  rect(x-3,y-3,76,76);
}

// save image
void saveImage(File f) {
  if (f != null) {
    PImage canvas = get(172,92,width-172,height-92);
    canvas.save(f.getAbsolutePath());
  }
}

// load image
void openImage(File f) {
  if (f != null) {
    int retries = 0;
    while(retries < 100) {
      PImage pic = loadImage(f.getPath());
      image(pic,172,92);
      retries += 1;
    }
  }
}
