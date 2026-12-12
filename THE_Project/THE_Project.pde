//declare the variables
int timer = 0;
ArrayList<Target> targets;//declare an arraylist for targets
float rotateSpeed;
Ginger ginger;
boolean IsPlaying = true;//the game statement
PopWindow win;
PopWindow lose;
int level = 1;
int IsWinning = 0;

//my assignment setup
void setup(){
  //make the canva
  size(600, 600);
  
  //declare the gingerbread man
  ginger = new Ginger();
  //declare the target arraylist, use the loop
  targets = new ArrayList<Target> ();
  for (int i = 0; i < 10; i++) {
    Target t = new Target();
    targets.add(t);
  }
  //declare the popwindows
  lose = new PopWindow("You Lose");
  win = new PopWindow("Merry Christmas");
}

void draw(){
  
  //the play statement
  if (IsPlaying == true){
    //setup the backgroud
    //initializing the structure and shapes, build a foundation for making objects
    background(33, 95, 50);
    noStroke();
    //decorate the background
    
    fill(178, 141, 83);
    circle(300, 300, 500); 
    
    //rotation
    pushMatrix();
    if (level == 1){
      rotateSpeed = 150.0;
    } else if (level == 2){
      rotateSpeed = 100.0;
    }
    translate(width/2, height/2);
    rotate(frameCount/rotateSpeed);
    
    //display the gingerbreadman
    ginger.display();
    
    //add targets into the arraylist
    for (int i = 0; i < targets.size(); i++) {
      targets.get(i).display();
    }
    popMatrix();
    
    //the winning condition
    if (IsPlaying == true && targets.size() == 0) {
      IsWinning = 1;
    }
    
    
    //display different popwindow in different states
    if (IsWinning == 2){
      IsPlaying = false;
      lose.display();
    }else if(IsWinning == 1){
      IsPlaying = false;
      win.display();
    }
  }else if (IsPlaying == false){//the level buttons
    
  }
}

//if the mouse clicked the target, the target disappear
void mouseClicked() {
  //eliminate the target when clicked
  for (int i = targets.size() - 1; i >= 0; i--) {
    if (targets.get(i).IsMouseOver() == true) {
      targets.remove(i);
    }
  }
  
  //the lose condition
  if (ginger.IsMouseOver() == true){
    IsWinning = 2;
  }
}

//the button actions
//void mousePressed(){
  //chose different game level
  
