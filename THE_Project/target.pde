class Target {
  PVector position;
  float size;
  color col;
  
  //constructor
  Target () {
    position =  new PVector(random(50 - 300, 550 - 300), random(50 - 300, 550 - 300));
    size =  random(30, 50);
    col =  color(random(255), random(255), random(255));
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
  
  //ismouseover, adjust if the mouse is over the target
  boolean IsMouseOver() {
    if (mouseX > position.x - size/2 + 300 && mouseX < position.x + size/2 + 300 && mouseY > position.y - size/2 + 300 && mouseY < position.y + size/2 + 300) {
      return true;
    } else {
      return false;
    }
  }
}
