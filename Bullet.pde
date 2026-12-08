class Bullet extends Floater
{
  Bullet (Spaceship ship) {
    myCenterX = ship.getmyCenterX();
    myCenterY = ship.getmyCenterY();
    myXspeed = ship.getmyXspeed();
    myYspeed = ship.getmyYspeed();
    myPointDirection = ship.getmyPointDirection();
    myColor = 255;
    accelerate(6.0);
  }
  public void move ()
  {    
    myCenterX += myXspeed;    
    myCenterY += myYspeed;
  }
  public void show() {
    fill(myColor);
    ellipse((float)myCenterX, (float)myCenterY, 5, 5);
  }
  public double getmyCenterX() {
    return myCenterX;
  }
  public double getmyCenterY() {
    return myCenterY;
  }
}
