// Blueprint to create counter objects(timers based on the count of frames).
class Counter {
 // Fields for berries
 int berryStart; // FrameCount when the berry timer starts
 int berryFinish; // End of interval (current frameCount)
 int berryInterval; // Frames interval
 
 // Fields for students
 int studentStart;
 int studentFinish;
 int studentInterval;

 // Constructor that initialises the counters.
 Counter () {
   berryStart = frameCount;
   berryFinish = 0;
   berryInterval = 0;
   
   studentStart = frameCount;
   studentFinish = 0;
   studentInterval = 0;

 }
 
 // Checks if interval has passed
 boolean berriesCounter(int interval) {
   berryFinish = frameCount;  //Current frame
   berryInterval = berryFinish - berryStart; //Frames since last reset  
   if (berryInterval >= interval) {
    berryStart = berryFinish;  //Reset counter
    return true;  // Enough time has passed
  } else {
    return false;  // Interval (required amount of frames) has not yet been reached
  }
 }
 
 //Same logic applies for making students change direction.
 boolean studentsMoveCounter(int interval) {
  studentFinish = frameCount;
   studentInterval = studentFinish - studentStart;
   if (studentInterval >= interval) {
    studentStart = studentFinish;
    return true;
  } else {
    return false;
  }
 }
 
 
 // Same logic applies to add new students.
 boolean addStudentsCounter(int interval) {
  studentFinish = frameCount;
   studentInterval = studentFinish - studentStart;
   if (studentInterval >= interval) {
    studentStart = studentFinish;
    return true;
  } else {
    return false;
  }
 }
}
