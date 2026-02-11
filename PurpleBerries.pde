// SUBCLASS used to create purple berries.
class PurpleBerries extends Berries {
  color c2; // Color for purple berries
  
  //Constructor
  PurpleBerries( int tempBerryX, int tempBerryY, int tempBerryW, int tempBerryH) {
    super(tempBerryX, tempBerryY, tempBerryW, tempBerryH); // Inherits the parentclass constructor
    c2 = color(128, 0, 128); //Purple fill color
  }
  
  //Draw purple berry
  void display() {
    fill(c2); // Set purple color 
    ellipse(berryX, berryY, berryW, berryH);
  }
}
    
