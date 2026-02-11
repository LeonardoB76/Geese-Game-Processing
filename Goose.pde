// Blueprint for creation of goose object.
class Goose {
  //Position an dimension fields
  float gooseX;  // x position 
  float gooseY;  // y position 
  float gooseH;  // height
  float gooseW;  // width 
 
 // Movement fields
  boolean moveUp = false;
  boolean moveDown = false;
  boolean moveRight = false;
  boolean moveLeft = false;
  boolean facingRight = true;
  
  // Constructor
  Goose (float tempGooseX, float tempGooseY, float tempGooseW, float tempGooseH) {
    gooseX = tempGooseX;
    gooseY = tempGooseY;
    gooseW = tempGooseW;
    gooseH = tempGooseH;
  }
  
  // Display Goose
  void display() {
    
    pushMatrix();  // Save current position and dimension goose
    
    translate (gooseX, gooseY); // Set Goose axis to goose X and gooseY
    
    // Flip Goose horizontally depending on movement direction
    if (!facingRight) {
      scale(-1,1);
    }
    
    // Draw body
    rectMode(CENTER);
    fill(0);
    ellipse(0, 0, gooseW,gooseH);
    
    // Draw neck
    fill(0);
    rect(gooseW*0.16, -gooseH*0.7, gooseW/4, gooseH*2);
    
    // Draw head
    fill(0);
    ellipse(gooseW*0.16, -gooseH*1.8, gooseW/2, gooseH/1.5);
    
    // Draw beak
    fill(255,50,0);
    triangle(gooseW*0.3, -gooseH*1.6, gooseW*0.3, -gooseH*2, gooseW*0.7, -gooseH*1.8);
    
    // Draw wing
    fill(200);
    ellipse(-gooseW*0.2, 0, gooseW*0.8, gooseH*0.7);

    // Right leg
    fill(255, 50, 0);
    rect(gooseW*0.23, gooseH*1.2, gooseW/7, gooseH*0.1);
    rect(gooseW*0.2, gooseH*0.8, gooseW/12, gooseH*0.7);
    
    // Left leg
    rect(-gooseW*0.03, gooseH*1.2, gooseW/7, gooseH*0.1);
    rect(-gooseW*0.05, gooseH*0.8, gooseW/12, gooseH*0.7);
   
    popMatrix(); //Undo transformations (isolate tranformations to the Goose)
      
      

  }
    
  // Goose movement
  void move() {
    // Keep Goose within window
    gooseX = constrain(gooseX, gooseW/2, width - gooseW/2);
    gooseY = constrain(gooseY, gooseH/2, height - gooseH/2);
    
       // Move up
       if (moveUp) {
         gooseY -= 5;
        }
        
       // Move down
       if (moveDown) {
         gooseY += 5;
        } 
       
       // Move left
       if (moveLeft) {
          gooseX -= 5;
          facingRight = false; // The goose gets flipped if it moves to the left.
        } 
       
       // Move right
       if (moveRight) {
          gooseX += 5;
          facingRight = true; // The goose gets flipped if it moves to the right.
       }
    }
    
  // Collision detection goose-students
  boolean gooseStudentsIntersect(Students students) {
    
    // Right edge goose "Rectangle" is left to the students left edge of student "rectangle"
    if (gooseX + gooseW/2 < students.studentX - students.hitboxW/2) {
      return false;
      
    // Left edge of goose is right to the students right edge
    } else if (gooseX - gooseW/2 > students.studentX + students.hitboxW/2) {
      return false;
      
    // Bottom edge goose is above the students top edge
    } else if (gooseY + gooseH/2 < students.studentY - students.studentH/2) {
      return false;
      
    // Top edge of goose is below the students bottom edge (hitbox fields are used, so that collision rectangle for students is correct)
    } else if (gooseY - gooseH/2 > students.studentY + students.hitboxH/2) {
      return false;
    
    // Collision! Shapes overlap
    } else {
      return true;
    }
  }
  
  // Collision detection goose-berries
   boolean gooseBerriesIntersect(Berries berries) {
    
    // Goose right edge is left of berry left edge
    if (gooseX + gooseW/2 < berries.berryX - berries.berryW/2) {
      return false;
      
    // Goose left edge is right of berry right edge
    } else if (gooseX - gooseW/2 > berries.berryX + berries.berryW/2) {
      return false;
      
    // Goose bottom edge is below berry top edge
    } else if (gooseY + gooseH/2 < berries.berryY - berries.berryH/2) {
      return false;
      
    // Goose top edge is below berry lower edge
    } else if (gooseY - gooseH/2 > berries.berryY + berries.berryH/2) {
      return false;
      
    // Collision! Shapes overlap
    } else {
      return true;
    }
      
    
  }
    
}
      
      
    

    
  
      
  
