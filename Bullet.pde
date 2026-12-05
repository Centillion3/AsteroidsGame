class Bullet extends Floater{
  private double myCenterX, myCenterY;
  private double myXspeed, myYspeed;
  private double myPointDirection;
  
  
  public Bullet(Spaceship theShip){
    myCenterX = theShip.getMyCenterX();
    myCenterY = theShip.getMyCenterY();
    myXspeed = theShip.getMyXspeed();
    myYspeed = theShip.getMyYspeed();
    myPointDirection = theShip.getMyPointDirection();
  }
  
  public void show(){
    ellipse((float)myCenterX, (float)myCenterY, 50, 50);
  }
  public void move() {
      myCenterX += myXspeed;
      myCenterY += myYspeed;
      double radians = myPointDirection * (Math.PI / 180);
      myXspeed += 5 * Math.cos(radians);
      myYspeed += 5 * Math.sin(radians);
  }
  
  public double getMyCenterX(){return myCenterX;}
  public double getMyCenterY(){return myCenterY;}
}
