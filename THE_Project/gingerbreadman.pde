class Ginger {
  //use the PVector for the position and velocity
  PVector position;
  //PVector velocity;
  
  //constructer
  Ginger() {
    position = new PVector(width/2 - 300, height/2 - 300);
    //velocity = new PVector(
  }
  
  //display function
  void display(){
    fill(149, 83, 20);
    ellipse(position.x, position.y - 130, 100, 100);
    //the body
    rectMode(CENTER);
    rect(position.x, position.y + 15, 100, 190);
    //legs
    rect(position.x - 30, position.y + 155, 40, 100);
    rect(position.x + 30, position.y + 155, 40, 100);
    //the arms
    rect(position.x + 125, position.y - 55, 150, 50);
    rect(position.x - 125, position.y - 55, 150, 50);
    //neck
    rect(position.x, position.y - 100, 50, 50);
    
    //add decoration
    //eys and buttons and smile face and shirt
    fill(255);
    ellipse(position.x - 20, position.y - 150, 20, 20);
    ellipse(position.x + 20, position.y - 150, 20, 20);
    
  }
  //IsMouseOver boolean value, if the mouse is over the gingerbread man, will lose game
  //the shape of the gingercread man is a crossing
  boolean IsMouseOver(){
    if (mouseX < position.x + 50 + 300 && mouseX > position.x - 50 + 300 && mouseY < position.y + 205 + 300 && mouseY > position.y - 200 + 300||
    mouseX > position.x - 200 + 300 && mouseX < position.x + 200 + 300 && mouseY > position.y - 75 + 300 && mouseY < position.y - 35 + 300) {
      return true;
    }else {
      return false;
    }
  }
}
  
  
    
