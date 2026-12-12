class PopWindow {
  PVector position;
  String lable;
  
  
  //constructor
  PopWindow(String t) {
    position = new PVector(width/2, height/2);
    lable = t;
  }
  
  //the display function
  void display() {
    fill(255, 219, 139);
    rectMode(CENTER);
    rect(300, 300, 450, 200);
    fill(255, 0, 0);
    textSize(60);
    textAlign(CENTER, CENTER);
    text(lable, position.x, position.y - 50);
    text("score:"+scorelog, position.x - 100, position.y +50);
  }  
}
