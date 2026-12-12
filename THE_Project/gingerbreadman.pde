class Ginger {
  //use the PVector for the position and velocity
  PVector position;
<<<<<<< HEAD
  PVector screenPos;
=======
>>>>>>> difficultylevelOVO
  
  //constructer
  Ginger() {
    position = new PVector(width/2 - 300, height/2 - 300);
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
    //smile!!!
    fill(229, 125, 149);
    rect(position.x - 20, position.y - 120, 20, 20);
    rect(position.x + 20, position.y - 120, 20, 20);
    rect(position.x - 15, position.y - 110, 20, 20);
    rect(position.x + 15, position.y - 110, 20, 20);
    rect(position.x, position.y - 105, 20, 20);
    //buttons!
    fill(157, 89, 183);
    ellipse(position.x, position.y - 40, 30, 30);
    ellipse(position.x, position.y, 30, 30);
    ellipse(position.x, position.y + 40, 30, 30);
    //shirt
    fill(255);
    rect(position.x + 165, position.y - 55, 25, 50);
    rect(position.x - 165, position.y - 55, 25, 50);
    rect(position.x, position.y + 65, 100, 20);
    rect(position.x - 30, position.y + 180, 40, 25);
    rect(position.x + 30, position.y + 180, 40, 25);
    //ribbons
    fill(255, 47 , 60);
    ellipse(position.x, position.y - 60, 20, 20);
    triangle(position.x, position.y - 60, position.x + 30, position.y - 80, position.x + 30, position.y - 40);
    triangle(position.x, position.y - 60, position.x - 30, position.y - 80, position.x - 30, position.y - 40);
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
  
  
    
