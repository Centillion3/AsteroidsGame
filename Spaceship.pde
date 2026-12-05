class Spaceship extends Floater  
{   
    public Spaceship(){
      corners = 3;
      xCorners = new int[corners];
      yCorners = new int[corners];
      xCorners[0] = -8; yCorners[0] = -8;
      xCorners[1] = 16; yCorners[1] = 0;
      xCorners[2] = -8; yCorners[2] = 8;
      
      myCenterX = width / 2;
      myCenterY = height / 2;
      myColor = color(255);
      myXspeed = 0; myYspeed = 0;
      myPointDirection = 0;
    }
    
    public void hyperSpace() {
        myCenterX = (int)(Math.random() * 600);
        myCenterY = (int)(Math.random() * 600);
        myPointDirection = (int)(Math.random() * 360);
        myXspeed = 0; myYspeed = 0;
    }
    
    public double getMyCenterX(){return myCenterX;}
    public double getMyCenterY(){return myCenterY;}
    public double getMyXspeed(){return myXspeed;}
    public double getMyYspeed(){return myYspeed;}
    public double getMyPointDirection(){return myPointDirection;}
}
