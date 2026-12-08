//your variable declarations here
Spaceship spaceship;
Star[] stars;
ArrayList<Bullet> bullets = new ArrayList();
ArrayList<Asteroid> asteroids = new ArrayList();
int seconds = 0;
public void setup() 
{
  size(500, 500);
  background(0);
  for (int i = 0; i<10; i++)
    asteroids.add(new Asteroid());
  spaceship = new Spaceship();
  stars = new Star[200];
  for (int i = 0; i<stars.length; i++)
    stars[i] = new Star();
}
public void draw() 
{
  background(0);
  if (seconds%300 == 0) { //adds new asteroids
    if (asteroids.size() < 10)
      asteroids.add(new Asteroid());
    seconds = 0;
  }

  for (int i = 0; i<stars.length; i++) //shows the stars
    stars[i].show();

  spaceship.move(); //spaceship moves
  spaceship.show();
  for (int j = bullets.size()-1; j > -1; j--) {
    bullets.get(j).move();
    bullets.get(j).show();
  }

  for (int i = asteroids.size()-1; i>-1; i--) { //asteroids
    asteroids.get(i).astmove();
    asteroids.get(i).show();
    if (dist(
      (float) asteroids.get(i).getmyCenterX(), 
      (float) asteroids.get(i).getmyCenterY(), 
      (float) spaceship.getmyCenterX(), 
      (float) spaceship.getmyCenterY())<10)
      asteroids.remove(i);  //spaceship collision
  }
  for (int i = asteroids.size()-1; i>-1; i--) { //asteroids
    for (int j = bullets.size()-1; j > -1; j--) {
      if (dist(
        (float) asteroids.get(i).getmyCenterX(), 
        (float) asteroids.get(i).getmyCenterY(), 
        (float) bullets.get(j).getmyCenterX(), 
        (float) bullets.get(j).getmyCenterY())<10) {
        asteroids.remove(i); //bullet collision
        bullets.remove(j);
        break;
      }
    }
  }
}
public void keyPressed() {
  if (key == 'd')
    spaceship.turn(7);
  else if (key == 'a')
    spaceship.turn(-7);
  else if (key == 'w')
    spaceship.accelerate(0.2);
  else if (key == 's')
    spaceship.accelerate(-0.2);
  else if (key == 'h') {
    background(255);
    spaceship.setCenterX((int)(Math.random()*501));
    spaceship.setCenterY((int)(Math.random()*501));
    spaceship.setmyPointDirection((int)(Math.random()*361));
    spaceship.setmyXspeed(0);
    spaceship.setmyYspeed(0);
  } else if (key == ' ') {
    bullets.add(new Bullet(spaceship));
  }
}
