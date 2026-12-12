class Button {
  PVector position;
  PVector size;
  color col;
  
  //constructor
  Button(float posX, float posY, float w, float h, color c){
    position = new PVector(posX, posY);
    size = new PVector(w, h);
    col = c;
  }
  
  //display function
  void display(){
    rectMode(CENTER);
    noStroke();
    fill(col);
    rect(position.x, position.y, size.x, size.y);
    
    if(IsMouseOver() == true) {
       //if the mouse is over make it bigger
       rect(position.x, position.y, size.x+5, size.y+5);
     }
  }
     
  //IsMouseOver the boolean value like all the ismouseover in other tabs
  boolean IsMouseOver() {
    if (mouseX > position.x -  size.x /2 && mouseX < position.x + size.x/2 && mouseY > position.y -  size.y /2 && mouseY < position.y + size.y/2) {
      return true;
    }else{
      return false;
    }
  }
}
