class Target {
  PVector position;
  float size;
  color col;
  //PVector realPos;
  //float angle;
  
  //constructor
  Target () {
    position =  new PVector(random(75 - 300, 525 - 300), random(75 - 300, 525 - 300));
    size =  random(30, 50);
    col =  color(random(255), random(255), random(255));
    //angle = frameCount/rotateSpeed;
    //realPos = new PVector(width/2+(cos(angle)*position.x - sin(angle)*position.y), height/2 + (sin(angle)*position.x + position.y*cos(angle)));
  }
  
  //display function
  void display() {
    fill(col);
    ellipse(position.x, position.y, size, size);
    if (IsMouseOver() == true){
      ellipse(position.x, position.y, size + 5, size + 5);
    }else{
      ellipse(position.x, position.y, size, size);
    }
  }
  //  calculate real position on the canvas
  PVector getRealPosition() {//PVector / reference. (n.d.). Retrieved from https://processing.org/reference/PVector.html
    float angle = frameCount/rotateSpeed;
    float cosA = cos(angle);
    float sinA = sin(angle);
    //calculate the realy position
    float realx = width/2 + (position.x * cosA - position.y * sinA);
    float realy = height/2 + (position.x * sinA + position.y * cosA);//Rotation Formula — Definition, Formula & Examples. (n.d.). Retrieved from https://www.mathwords.com/r/rotation_formula.htm

    return new PVector(realx, realy);
  }
  //structure idea from the inclass practice lunar lander/escape maze
  //The Coding Train. (2015, July 28). 1.2: PVector class - The Nature of Code [Video file]. Retrieved from https://www.youtube.com/watch?v=7nTLzLf7jUg
  
  //ismouseover, adjust if the mouse is over the target
  boolean IsMouseOver() {
    PVector realPos = getRealPosition();
    if (mouseX > realPos.x - size/2 && mouseX < realPos.x + size/2 && mouseY > realPos.y - size/2 && mouseY < realPos.y + size/2) {
      return true;
    } else {
      return false;
    }
  }
    
}
