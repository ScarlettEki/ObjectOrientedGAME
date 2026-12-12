class PopWindow {
  PVector position;
  String text;
  
  //constructor
  PopWindow(String t) {
    position = new PVector(width/2, height/2);
    text = t;
  }
    
  void display(){
    fill(255, 219, 139);
    rect(300, 300, 450, 200);
    fill(255, 0, 0);
    textSize(60);
    textAlign(CENTER, CENTER);
    if (IsWinning == true){
      text(text, width / 2, height/2 - 50);
      text("score:", width / 2 - 100, height/2 + 50);
    }else{
      text(text, width / 2, height/2 - 50);
      text("score:", width / 2 - 100, height/2 + 50);
    }
  }
  
}
