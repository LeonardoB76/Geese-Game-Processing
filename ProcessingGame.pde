// Lists game objects
ArrayList<RedBerries> redBerryList = new ArrayList<RedBerries>();
ArrayList<PurpleBerries> purpleBerryList = new ArrayList<>();
ArrayList<Boys> boysList = new ArrayList<>();
ArrayList<Girls> girlsList = new ArrayList<>();

// Game objects
Goose g; // Goose controlled by player
Berries berries; // Object used to add new berries
Students students; // Object used to add new students

// Score of player fields
int points = 0;  // Score
int highScore = 0; // Highest score recorded
int redBerryPoints = 1;  // Collision with red berries ups the score by 1 point
int purpleBerryPoints = 2;  // Collision with purple berries ups the score by 2 points

// Timer fields dependant on millis() function
int startTime;
int decimals;
int seconds;
int minutes;

void setup() {
  size(1200, 800); // Set window size

  // Initialise objects
  berries = new Berries(int (random(50, 1150)), int (random(50, 800)),10,10);  // Initialise berries object, utilised for berry spawning.
  students = new Students(width/2, 0, 20,20); //Initialise students, utilised for student spawning.
  g = new Goose (width/2, height/2, 25, 12.5); //Initialise goose at the center of the screen.
  
  // Add initial students and berries when the game starts.
  addInitialBerries(5);  // 5 red berries and 5 purple berries
  addInitialStudents(2);  // 2 girls and 2 boys
  
  startTime = millis();  // set start time of game at 0
 
}

void draw() {
  background(0,200,0); // Green background
  
  // Draw initial berries and added berries
  drawBerries();
  
  // Draw initial students and added students
  drawBoys();
  drawGirls();
  
  //Check for collision goose-boys and goose-girls
  checkCollision(boysList, girlsList);
  
  // Draw goose and update goose movement
  g.display();
  g.move();
  
  /* Methods for checking goose-berries collision,
  addition of points, and removal of "eaten" berries.*/
  redBerryCollision();
  purpleBerryCollision();
  
  // Add berries and students every 10 seconds
  berries.addBerries();
  students.addStudents();

  // Draw timer and scoreboard
  addTimerAndPoints();
  
  // Game over screen
  gameOverScreen();
 
}

 // Methods for initialisation 
 void addInitialBerries(int amount) {
   //Spawn the red berries and purple berries in a random position 
    for (int i =0; i < amount; i++) {
    redBerryList.add(new RedBerries(int(random(berries.berryW/2,
    width - berries.berryW)), int (random(berries.berryH/2,
    height -berries.berryH/2)),10,10));
    
    purpleBerryList.add(new PurpleBerries(int(random(berries.berryW/2,
    width - berries.berryW)),
    int (random(berries.berryH/2,
    height -berries.berryH/2)), 20,20)); 
    }
 }
 
 void addInitialStudents (int amount) {
   /* Spawn "amount" of boys and girls students at the top center 
   of the screen.*/
   for (int i =0; i < amount; i++) {
    boysList.add(new Boys(width/2, 0, 20, 20));  // Add boys
    girlsList.add(new Girls(width/2, 0, 20, 20));  // Add girls
   }
  }

  // Methods for drawing initialised objects.
  void drawBerries() {
  // Draw red berries
    for (RedBerries rB : redBerryList) {
      rB.display();
    }
  // Draw purple berries
    for (PurpleBerries pB : purpleBerryList) {
      pB.display();
    }
  }
  
  void drawBoys() {
    // Draw each boys object and update movement
    for (Boys boys : boysList) {    // Loop through the Boys objects
      boys.display();
      boys.move();
    }
  }
  
    void drawGirls() {
    // Draw each girls object and update movement
    for (Girls girls : girlsList) {  // Loop through all the Girls objects
    girls.display();  
    girls.move();
    }
 }
  
  // Checks collision goose-boys and goose-girls
  boolean checkCollision(ArrayList<Boys> boysList, ArrayList<Girls> girlsList) {
    for (Girls girls : girlsList) {  // Loop through the Girls objects
       if (g.gooseStudentsIntersect(girls)) {
       return true;  // Return that collision has been detected
       } 
    }
    
    for (Boys boys : boysList) {  // Loop through the Boys objects
      if (g.gooseStudentsIntersect(boys)) {
       return true;  // Return that collision has been detected
       } 
    }
    
    return false;  // Return that no collision has been detected
  }
  
    // Methods for checking goose-berries collision.
  void redBerryCollision() {
       // Check for collision with a red berry and remove the corresponding berry if collision occurs.
   for (int i = redBerryList.size()-1; i >= 0; i--) {
      if (g.gooseBerriesIntersect(redBerryList.get(i))) {
      redBerryList.remove(i);  // Remove intersected berry
      points += redBerryPoints;  // Add 1 point to score after every collision
    }
   }
  }
  
  void purpleBerryCollision() {
    // Check for collision with a purple berry and remove corresponding berry if collision occurs.
    for (int i = purpleBerryList.size()-1; i >= 0; i--) {
      if (g.gooseBerriesIntersect(purpleBerryList.get(i))) {
      purpleBerryList.remove(i); // Remove intersected berry
      points += purpleBerryPoints;  // Add 2 points to score after every collision
    }
    }
  }
  
  // Show game over screen
  void gameOverScreen() {
    if (checkCollision(boysList, girlsList)) {  // If collision is detected
      fill(255, 255, 0);
      rectMode(CENTER); 
      rect(width/2, height/2, 600, 300);
      fill(255,0,0);
      textSize(30);
      text("GAME OVER", 510, 300);  // Draw GAME OVER
      if ( points > highScore ) {
        highScore = points;
      }
      text ("HIGHSCORE: " + highScore, 500, 500);  // Show highscore
      text("CLICK ANYWHERE ON WINDOW TO RESTART", 330, 400);  // Show how to restart the game
      noLoop(); // Stop the game
  }
  }
  

  
  // Method to draw the timer and the scoreboard.
  void addTimerAndPoints() {
    int elapsedTime = millis() - startTime;  // Time that elapses at the beginning of every game (restart too)
    decimals = (elapsedTime / 10) % 100;  // Hundredths of a second
    seconds = (elapsedTime / 1000) % 60; // Seconds counter that resets after reaching 60
    minutes = (elapsedTime / 60000);  // Minutes
    
    fill(0);   // Black color
    textSize(50);
    
    // Format display (00:00:00)
    if (seconds < 10) {
      text("Timer: " + "0" + minutes + ":0" + seconds + ":"+ decimals, 40, 50);
    } else if (seconds < 10 && minutes >= 10){
      text("Timer: " + minutes + ":" + seconds + ":"+ decimals, 40, 50);
    } else {
      text("Timer: " + "0" + minutes + ":" + seconds + ":"+ decimals, 40, 50);
    }
    
    fill(0); // Black colored text
    textSize(50);
    text("Points: "+ points, 40, 100);  // Draw scoreboard below the timer
  }
  
  // Resets everything in the game like at the start if the player wants to play again.
  void restartGame() {
    points = 0;  // Reset points
    redBerryList.clear();  // Remove every red berry object
    purpleBerryList.clear();  // Remove every purple berry object
    boysList.clear();  // Remove every boy
    girlsList.clear();  // Remove every girl 
  
    addInitialBerries(5);  // Add initial berries
    addInitialStudents(2);  // Add initial students
    
    berries = new Berries(int (random(50, 1150)), int (random(50, 800)),10,10);  // reset berries object, utilised for berry spawning.
    students = new Students(width/2, 0, 20,20); //reset students object, utilised for student spawning.
    
    
    g = new Goose(width/2, height/2, 25, 12.5);  // Reset goose 
  
    // Reset timer values
    startTime = millis();
    decimals = 0;
    seconds = 0;
    minutes = 0;
  }


 // Goose movement dependent on user input 
 void keyPressed() {
    if (keyCode == UP) {  // If top arrow key is pressed
      g.moveUp = true;
    } else if (keyCode == DOWN) {  // If down arrow key is pressed
      g.moveDown = true;
    } else if ( keyCode == RIGHT) {  // If right arrow key is pressed 
      g.moveRight = true;
    } else if (keyCode == LEFT) {  // If left arrow key is pressed
      g.moveLeft = true; 
  }
 }
  
 void keyReleased() {
    if (keyCode == UP) {  // If top arrow key is released
      g.moveUp = false;
    } else if (keyCode == DOWN) {  // If down arrow key is released
      g.moveDown = false;
    } else if ( keyCode == RIGHT) {  // If right arrow is released
      g.moveRight = false;  
    } else if (keyCode == LEFT) {  // If left arrow is released
      g.moveLeft = false; 
    }
  }
  
  void mousePressed() {  // If player clicks anywhere on window
    if (checkCollision (boysList, girlsList)) {
       restartGame();  // Reset everything
       loop();  // Restart draw()
    }
  }
