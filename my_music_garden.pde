
Table songs;
Song[] songObjects;


void setup() {
  size( 900, 700 ) ;
  
//Loading excel file sheet
  songs = loadTable("songs.csv", "header") ;
  songObjects = new Song[songs.getRowCount()];
  
  
  //Using for loop to count the row remaining for the csv reading and to create each object in a class
  for( int s = 0; s < songs.getRowCount(); s++ ) //Counts rows in the file, once s = row count, the loop will break
  {
  //Make program read the csv file
    String song = songs.getString (s, "Song") ;
    String genre = songs.getString(s, "Genre") ;
    String topic = songs.getString(s, "Topic") ;
    String time = songs.getString(s, "Time") ;
 
// Creating starting points at 0 for each object
    float x = 0;
    float y = 0;
    songObjects[s] = new Song (song, genre, topic, time, x, y);
}
 }


  void draw() {
  
  fill(255, 252, 235);
  rect(0, 10, 490, 670) ;
  
  fill(25, 35, 65) ;
  rect(445, 10, 490, 670) ;
  noStroke() ;
  
  // The loop will go through each object and will display it on the screen
  // Data is taken from a loop in a setup function, already created objects are going to be visually displyed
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
     
// Creating constructor to distribute data recieved from CSV reading file, for loop in a setup function
     Song( String s, String g, String t, String tm, float posX, float posY) {
       song = s;
       genre = g;
       topic = t;
       time = tm;
       
       x = posX;
       y = posY;
     }
     
       void display() {
    
    //Check the topic and colour, goes over each of the statement
  
    if (topic.equals ("Sadness")) {
     fill(190, 215, 235);
    }
    else if (topic.equals ("Love")) {
     fill(170, 75, 95) ;
    }
    else if (topic.equals ("Motivation")) {
    fill(232, 220, 200) ;
    }
    else if (topic.equals ("Energetic")) {
    fill (245, 190, 205) ;
    }
    // If the topic is not regognised
   else {
     fill(0,0,0);
   }
 


//Check the ganre for the shape
// the if statement will recieve the information from each object saved in an array, each variable has been declared and distributed.
if (genre.equals ("Pop")) {
  ellipse(x, y, 26, 26) ;
}
else if (genre.equals ("Rock")){
rect( x - 13, y - 13, 26, 26) ;
}
// Draw a triangle according to the points 
else if (genre.equals( "Electronic")) {
  triangle(x, y - 13, x - 13, y + 13, x + 13, y + 13);
}
//Draws any quad according to the coordinates given
else if (genre.equals("R&B")) {
  quad(x, y - 13, x + 13, y, x, y + 13, x - 13, y) ;
}
  }
   }
 
