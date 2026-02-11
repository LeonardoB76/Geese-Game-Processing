//PARENT CLASS Students, blueprint for student objects
class Students {
  // Fields
  float studentX;  // X position
  float studentY;  // Y position
  float studentW;  // Width dimension
  float studentH;  // Height dimension
  
  color skin1;  // Light skincolor
  color skin2;  // Dark skincolor
  boolean skinColor;  // Random boolean to decide skincolor of student
  color shirtColor;  // Random shirt color
  color pantsColor;  // Random pants color
  
  float speedX; // Horizontal speed
  float speedY; // Vertical speed
  Counter counter; //Counter object to calculate intervals with frameCount()

  float hitboxW;  // Value for collision detection
  float hitboxH;  // Value for collision detection

  //Constructor
  Students(float tempStudentX, float tempStudentY, float tempStudentW, float tempStudentH) {
    studentX = tempStudentX;
    studentY = tempStudentY;
    studentW = tempStudentW;
    studentH = tempStudentH;
    
    // Assign random colors for shirt and pants
    shirtColor = color(random(255), random(255), random(255));
    pantsColor = color(random(255), random(255), random(255));
    
    // Random skintone (50% chance)
    skinColor = random(1) < 0.5;
    skin1 = color(255, 220, 177); //Light skin
    skin2 = color(166, 97, 51);  //Dark skin
    
    // Initialise counter object
    counter = new Counter();
    
    // Assign random initial speed value
    speedX = random (-2, 2);  //Random horizontal begin speed
    speedY = random (-2, 2);  //Random vertical begin speed
    
    // Student rectangle hitbox
    hitboxW = studentW *0.9;
    hitboxH = studentH *6.5;
  }
  
  // Display student
  void display() {
    
    // set rectangle mode to center
    rectMode(CENTER);
     
    // Shirt(body)
    fill(shirtColor);
    rect(studentX, studentY + studentH, studentW/2, studentH); 
    
    // 50% chance dark skin and 50% chance light skin
    if (skinColor) {
      fill(skin1);
    } else {
      fill(skin2);
    }
    
    // Head
    ellipse(studentX, studentY, studentW, studentH);
    
    // Arms
    rect(studentX - studentW*0.4, studentY + studentH, studentW/3.5, studentH);
    rect(studentX + studentW*0.39, studentY + studentH, studentW/4, studentH);
    
    // Legs
    rect(studentX - studentW*0.13, studentY + studentH*2.4, studentW/4, studentH*0.8);
    rect(studentX + studentW*0.13, studentY + studentH*2.4, studentW/4, studentH*0.8);
    
    // Pants
    fill(pantsColor);
    rect(studentX - studentW*0.13, studentY + studentH*1.75, studentW/4, studentH/2);
    rect(studentX + studentW*0.13, studentY + studentH*1.75, studentW/4, studentH/2);   
  }
  
  // Movement Students
  void move() {
    
    // Update student x and y position
    studentX += speedX;
    studentY += speedY;
    
   // After a random frame interval (60-120) occasionally change direction(speedX and speedY)
   if (counter.studentsMoveCounter(int (random(60,120)))) {
     speedX = lerp(speedX, int(random(-5,5)), 0.5);  //Smoothly change direction using linear interpolation
     speedY = lerp(speedY, int(random(-5,5)), 0.5);
   }
   
   // Students cannot move offscreen. Change speed direction if screen limits have been reached.
   if (studentX > width || studentX < 0) {
    speedX = -speedX;
   }
   if (studentY > height || studentY < 0) {
    speedY = -speedY;
   }
  }
  
  // Add new Students to the game every 10 seconds
  void addStudents() {
    // 60 FPS so after 600 frames
    if (counter.addStudentsCounter(600)) {
      for (int i = 0; i < 2; i ++) {
        boysList.add(new Boys(width/2, 0, 20, 20)); //Add two boy students to screen
        girlsList.add(new Girls(width/2, 0, 20, 20)); //Add two girl students to screen
      }
    }
   }
 }
   

  

  

  
  
  
  
    
  
