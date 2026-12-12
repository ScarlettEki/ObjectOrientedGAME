//Merry christmas!!
PImage Christmas;//adding an background image to make it looks better!

//declare the variables
float rotateSpeed;
boolean isPlaying = true;
boolean IsWinning;//a boolean value to adjust if is win/lose
ArrayList<Target> targets;//declare an arraylist for targets
Ginger ginger;
PopWindow win;
PopWindow lose;
int IsPlaying = 0; // winningstatement; 1 is winning; 2 is losing; 0 is playing
Button easygreen;//level choice buttons
Button hardred;
int level = 1;
int targetsCount = 10;//set the amout of target

//make an Variable for score
int scorelog;

//my assignment setup
void setup(){
  //make the canva
  size(600, 600);
  
  //the christmas background
  imageMode(CENTER);
  Christmas = loadImage("Christmas background.jpeg");
  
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
  //declare the level selection buttons
  easygreen = new Button(150, 450, 150, 75, color(0, 255, 0));
  hardred = new Button(450, 450, 150, 75, color(255, 0, 0));
  
  restart(level);//initial the game
}

//use a function to restart the game
void restart(int chosedlevel){
  level = chosedlevel;//use the chosed level
  targets.clear();//https://processing.org/reference/clear_.html
  //surprise that this would be working....
  //clear the background, reset the targets by overlay
  
  //erase all the targets on the canvas and add new targets 
  for (int i = 0; i < targetsCount; i++) {
    targets.add(new Target());
  }

  IsPlaying = 0;//set the gamemode back to playing
  scorelog = 0;//initialize the score
}

  
//make a function to draw the background
void drawBG(){
  //initializing the structure and shapes, build a foundation for making objects
    noStroke();
    
    //the plate
    fill(178, 141, 83);
    circle(300, 300, 500); 
    
    //rotation
    pushMatrix();
    translate(width/2, height/2);
    if (level == 1){
      rotateSpeed = 150.0;
    } else if (level == 2){
      rotateSpeed = 100.0;
    }//set the play speed
    rotate(frameCount/rotateSpeed);
    
    //display the gingerbreadman
    ginger.display();
    
    //add targets into the arraylist
    for (int i = 0; i < targets.size(); i++) {
      targets.get(i).display();
    }
    popMatrix();
}

  
void draw(){
  background(33, 95, 50);
  noStroke();
  //decorate the background
  image(Christmas, 300, 300);
    
  //the play statement
  if (IsPlaying == 0){
    //setup the backgroud
    drawBG();
    fill(255);
    textSize(60);
    textAlign(CENTER, CENTER);
    text(scorelog, width - 25, height - 25);
    
    //the winning condition
    if (IsPlaying == 0 && targets.size() == 0) {
      IsPlaying = 1;
    }    
  }else {
    //the level buttons
    easygreen.display();
    hardred.display();
    
    //display different popwindow in different states
    if (IsPlaying == 2){
      lose.display();
    }else if(IsPlaying == 1){
      win.display();
    }
  }
}

//if the mouse clicked the target, the target disappear
void mouseClicked() {
  //eliminate the target when clicked
  for (int i = targets.size() - 1; i >= 0; i--) {
    if (targets.get(i).IsMouseOver() == true) {
      targets.remove(i);
      scorelog += 1;
    }
  }
  
  //the lose condition
  if (ginger.IsMouseOver() == true){
    IsPlaying = 2;
  }
}

//the button actions
void mousePressed(){
  //chose different game level
  if (mousePressed == true){
    if (IsPlaying != 0){
      if (easygreen.IsMouseOver() == true){
        restart(1);//the ratate speed is lower
      }else if(hardred.IsMouseOver() == true){
        restart(2);//the rotate speed is higher
      }//restart the game with selected game level
      IsPlaying = 0;//set the gamestate back to playing
    }
  }
}
