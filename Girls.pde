//SUBCLASS girls students.
class Girls extends Students {
  color hairColor;  // Random hair color
  
  //Constructor
  Girls(float tempStudentX, float tempStudentY, float tempStudentW, float tempStudentH) {
    super(tempStudentX, tempStudentY, tempStudentW, tempStudentH);  // Girls inherit the appearence of a normal student, but have also hair.
    hairColor = color(random(255), random(255), random(255));  // Assign random hair color
  }
  
  // Override display method
  void display() {
    
    super.display();  // Inherit Students class body
    
    // Add hair
    fill(hairColor);
    pushMatrix();  // Checkpoint coordinates student
    translate(studentX - studentW * 0.5, studentY); // Center tranformation around these coordinates
    rotate(PI/4); // Rotate ellipse 45 degrees
    ellipse(0, 0, studentW/3, studentH*1.4);
    popMatrix();  // Undo transformation, so that only this ellipse is affected by the rotation.
    
    pushMatrix();
    translate(studentX + studentW * 0.5, studentY);
    rotate(-PI/4);  // Mirror ellipse above
    ellipse(0, 0, studentW/3, studentH*1.4);
    popMatrix();
    
    
    
  }
}
