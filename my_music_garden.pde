
Table songs;
Song[] songObjects; //Creating an empty array to store objects


void setup() {
  size( 900, 700 ) ;
  
//Loading excel file sheet
  songs = loadTable("songs.csv", "header") ;
  
  // Creating an array to store each song as an object, array will secure a spot for each song from csv file
  songObjects = new Song[songs.getRowCount()];
  
  int dayCount = 0;
  int nightCount = 0;
  
  
  //Using for loop to count the row remaining for the csv reading and to create each object in a class
  for( int s = 0; s < songs.getRowCount(); s++ ) //Counts rows in the file, once s = row count, the loop will break
  {
  //Make program read the csv file
    String song = songs.getString (s, "Song") ;
    String genre = songs.getString(s, "Genre") ;
    String topic = songs.getString(s, "Topic") ;
    String time = songs.getString(s, "Time") ;
 
 
    int row;
    int col;
    float x = 0;
    float y = 0;
    
    //Count night and day songs, each independently
    // The counting method allows 20 songs in a row
    if (time.equals("Day")) {
      row = dayCount / 20;
      col = dayCount % 20;
      dayCount++;
    }
    //Checks the position for night song
   else {
     row = nightCount / 20;
     col = nightCount % 20;
     nightCount++;
}

// Create a wave effect using sin function, due to which oscillation in values accurs.
float wave = sin(col * 0.5f) * 30; //Creates moderate amplitude and frequency 

// Calculates horizontal position of each song
x = 45 + col * 42.6f;

// Position songs in the Day and Night sections, using y axis, as location depends on vertical points
  if (time.equals("Day")) {
    y = 100 + row * 90 + wave; //Starting point according to y is 100, at the top of the canvas
}
  else {
    y = 450 + row * 90 + wave;
}
// Creates object in an array with appropriate attributes
  songObjects[s] = new Song (song, genre, topic, time, x, y, row, col); 
}
 }

 void draw() {
  // This loop works with day area and uses coordinates up to 350 according to the y axis
  for (int y = 0; y < 350; y++) {
    float amount = map(y, 0, 350, 0, 1); //This function converts y point into a numbers starting from 0
    float red = lerp(255, 218, amount);
    float green = lerp(248, 207, amount);//Uses in between shades from lightest given to the darkest
    float blue = lerp(230, 174, amount);

    stroke(red, green, blue); //Stores a result of shading 
    line(0, y, 900, y); //Draws a line in the correct shade 
}

// Day decorative waves
noFill();
stroke(190, 155, 90, 100);
strokeWeight(1.5);

  for (int w = 0; w < 10; w++) { //Loop to draw each line step by step by iteration.
    beginShape();
//This loop ensures the wave goes through the canvas wich is 900 px by x axis
    for (int x = 0; x < 900; x += 5) {
      float y = 0 + w * 35 + sin(x * 0.015 + w) * 18; // each wave 35 px lower by y axis and uses sin function alongside with amplitude and frequency
      
      vertex(x, y); // takes the coordinates for points
}

endShape();
}


 for (int y = 350; y < 700; y++) {
  float amount = map(y, 350, 700, 0, 1);
  float red = lerp(38, 3, amount);
  float green = lerp(53, 9, amount);
  float blue = lerp(92, 28, amount);

  stroke(red, green, blue);
  line(0, y, 900, y);
}

  // Night decorative waves
  noFill();
  stroke(210, 220, 235, 130);
  strokeWeight(1.5);

for (int w = 0; w < 10; w++) {
  beginShape();

  for (int x = 0; x < 900; x += 5) {
    float y = 360 + w * 35 + sin(x * 0.015 + w) * 18;
    vertex(x, y);
}

endShape();
}
  
  //The color of the main wave
   stroke(110, 116, 125);
   strokeWeight(10);
   stroke(235, 238, 242);
   strokeWeight(5);
  
  //This loop goes through each song in an array
  for(int i = 0; i < songObjects.length; i++) {
    for(int j = 0; j < songObjects.length; j++) { //Second loop goes through each song to compare them, using if statement
      
      //Checks if the songs meet the conditions to connect them with drawing line
      if(songObjects[i].time.equals(songObjects[j].time) && 
        songObjects[i].row == songObjects[j].row &&
        songObjects[j].col == songObjects[i].col + 1) {

       line(songObjects[i].x, songObjects[i].y, //If the statement is true, the program takes coordinates of both to connect them
       songObjects[j].x, songObjects[j].y);
}
 }
  }
  
  // This loop goes through each object in an array and visually displayes each 
 for(int s = 0; s < songObjects.length; s++){
   songObjects[s].display();
}
 }
    
    //Create class, as a template for each object and declare the information each object will contain
   class Song {
     String song;
     String genre;
     String topic;
     String time;
     float x;
     float y;
     int row;
     int col;

// Creating constructor to distribute data recieved from CSV reading file, for loop in a setup function
     Song( String s, String g, String t, String tm, float posX, float posY, int r, int c) {
       song = s;
       genre = g;
       topic = t;
       time = tm;
       x = posX;
       y = posY;
       row = r;
      col = c;
     }
     
     //Function to display each object 
       void display() {
         
    //Checks the topic for appropriate color
      if (topic.equals("Sadness")) {
       fill(6, 74, 61); // Imperial Malachite
}
     else if (topic.equals("Love")) {
       fill(101, 13, 44); // Black Cherry
}
     else if (topic.equals("Motivation")) {
       fill(128, 96, 29); // Antique Champagne
}
     else if (topic.equals("Energetic")) {
       fill(48, 32, 82); // Royal Amethyst
}
     else {
       fill(0, 0, 0);
}
    //Checks each objects' genre to use the appropriate shape
    if (genre.equals ("Pop")) {
      stroke(140, 105, 50); //
      strokeWeight(4);
      ellipse(x, y, 26, 26);

      stroke(255, 230, 175);
      strokeWeight(1);
      ellipse(x, y, 26, 26);
}

    else if (genre.equals ("Rock")){
    // Outer outline
      stroke(85, 96, 112);
      strokeWeight(4);
      rect(x - 13, y - 13, 26, 26);

      //Inner outline
      stroke(245, 248, 255);
      strokeWeight(1);
      rect(x - 13, y - 13, 26, 26);
}
     // Draws a triangle according to the points 
     else if (genre.equals( "Electronic")) {
     
       stroke(65, 91, 145);
       strokeWeight(4);
       triangle(x, y - 13, x - 13, y + 13, x + 13, y + 13);

    
      stroke(210, 230, 255);
      strokeWeight(1);
      triangle(x, y - 13, x - 13, y + 13, x + 13, y + 13);
}

    else if (genre.equals("R&B")) {
     
        stroke(125, 75, 95);
        strokeWeight(4);
        quad(x, y - 13, x + 13, y, x, y + 13, x - 13, y);

    
       stroke(255, 220, 230);
       strokeWeight(1);
       quad(x, y - 13, x + 13, y, x, y + 13, x - 13, y);
}
  }
   }
 
