// PARENT CLASS for creation of berries.
class Berries {
  // Fields
  float berryW;  // width
  float berryH;  // height
  int berryX;   // x position
  int berryY;  // y position
  Counter counter; //Counter object to be used for intervals when new berries spawn
  
  // Constructor
  Berries( int tempBerryX, int tempBerryY, float tempBerryW, float tempBerryH) {
    counter = new Counter(); // Initialise counter
    berryX = tempBerryX; // Set x position
    berryY = tempBerryY;  // Set y position
    berryW = tempBerryW;  // Set width
    berryH = tempBerryH;  // Set height
  }
  
  // Display() method needs to be overwritten by subclasses.
  void display() {
  }
  
  // Add berries to the game.
  void addBerries() {
  // If ten seconds have passed add 5 new red berries and 5 new purple berries.
  if (counter.berriesCounter(600)) {
    for (int i = 0; i < 5; i++) {
      //Add new berries in random positions
      redBerryList.add(new RedBerries(int(random(berryW/2, width - berryW)), int (random(berryH/2, height -berryH/2)),10,10));
      purpleBerryList.add(new PurpleBerries(int(random(berryW/2, width - berryW)), int (random(berryH/2, height -berryH/2)), 20,20));
    }
   }
  }
}

    
  
  
  
  
    
    
  
  

  
