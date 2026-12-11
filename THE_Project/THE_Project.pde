//decalre the variables
int positionX;
int positionY;
float size;

//my assignment setup
void setup(){
  //make the canva
  size(600, 600);
    
}

void draw(){
  positionX = width/2;
  positionY = height/2;
  
  //setup the backgroud
  //initializing the structure and shapes, build a foundation for making objects
  background(255);
  noStroke();
  fill(155);
  circle(positionX, positionY, 500); 
  
  //check the position of gingerbread man
  //use the center point as reference
  fill(100);
  ellipse(positionX, positionY - 150, 100, 100);
  //the body
  rectMode(CENTER);
  rect(positionX, positionY + 15, 100, 180);
  //legs
  rect(positionX - 30, positionY + 15 + 90 + 50, 40, 100);
  rect(positionX + 30, positionY + 15 + 90 + 50, 40, 100);
  //the arms
  rect(positionX + 125, positionY - 40 - 15, 150, 40);
  rect(positionX - 125, positionY - 40 - 15, 150, 40);
  //neck
  rect(positionX, positionY - 100, 30, 50);
  
  //the target shapes
  size = random(10, 30);
  fill(255, 0 ,0);
  ellipse(positionX, positionY, size, size);
}
