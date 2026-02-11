// SUBCLASS used to create red berries.
class RedBerries extends Berries {
  // Field
  color c1; // Color red berry
  //Constructor
  RedBerries(int tempBerryX, int  tempBerryY, float tempBerryW, float tempBerryH) {
    super(tempBerryX, tempBerryY, tempBerryW, tempBerryH);  // Inherits the parentclass constructor
    c1 = color(255,0,0); // Red color
    
  }
  
  // Draw red berry
  void display() {
    fill(c1);  // Set red fill color
    ellipse(berryX, berryY, berryW, berryH);
  }
}
