//declare the variables
int timer = 0;
float rotateSpeed;
boolean isPlaying = true;
boolean IsWinning;//a boolean value to adjust if is win/lose
ArrayList<Target> targets;//declare an arraylist for targets
Ginger ginger;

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
}

void draw(){
  
  //setup the backgroud
  //initializing the structure and shapes, build a foundation for making objects
  background(33, 95, 50);
  noStroke();
  //decorate the background
  
  fill(178, 141, 83);
  circle(300, 300, 500); 
  
  //rotation
  rotateSpeed = 100.0;
  pushMatrix();
  translate(width/2, height/2);
  rotate(frameCount/rotateSpeed);
  
  //display the gingerbreadman
  ginger.display();
  
  //add targets into the arraylist
  for (int i = 0; i < targets.size(); i++) {
    targets.get(i).display();
  }
  
  popMatrix();
}

//if the mouse clicked the target, the target disappear
void mouseClicked() {
  for (int i = targets.size() - 1; i >= 0; i--) {
    if (targets.get(i).IsMouseOver() == true) {
      targets.remove(i);
    }
  }
}
