Spaceship spaceship;
Asteroid asteroid;
Bullet bullet;

boolean isUpPressed = false;
boolean isLeftPressed = false;
boolean isRightPressed = false;
boolean isShootPressed = false;

Star[] stars = new Star[100];
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
ArrayList<Bullet> bullets = new ArrayList<Bullet>();

public void setup() 
{
  size(600, 600);
  spaceship = new Spaceship();
  asteroid = new Asteroid();
  for(int i = 0; i < 100; i++){stars[i] = new Star();}
  for(int i = 0; i < 15; i++){asteroids.add(new Asteroid());}
}

public void draw() 
{
  background(0);
  for(int i = 0; i < stars.length; i++){
    stars[i].show();
  }
  for(int i = 0; i < asteroids.size(); i++){
    asteroids.get(i).move();
    asteroids.get(i).show();
    if(dist((float)asteroids.get(i).getMyCenterX(), 
            (float)asteroids.get(i).getMyCenterY(), 
            (float)spaceship.getMyCenterX(), 
            (float)spaceship.getMyCenterY()) <= 30) {
        asteroids.remove(i);
        i--;
    }
  }
  if (isUpPressed) {
    spaceship.accelerate(0.1);
  }
  if (isLeftPressed) {
    spaceship.turn(-7);
  }
  if (isRightPressed) {
    spaceship.turn(7);
  }
  
  if(isShootPressed){
    bullets.add(new Bullet(spaceship));
    isShootPressed = false;
  }
  
  for(int i = bullets.size() - 1; i >= 0; i--) {
    bullets.get(i).move();
    bullets.get(i).show();
    for(int j = asteroids.size() - 1; j >= 0; j--) {
      if(dist((float)asteroids.get(j).getMyCenterX(),
              (float)asteroids.get(j).getMyCenterY(),
              (float)bullets.get(i).getMyCenterX(),
              (float)bullets.get(i).getMyCenterY()) <= 30) {
        asteroids.remove(j);
        bullets.remove(i);
        break;
      }
    }
  }
  
  spaceship.move();
  spaceship.show();
}


public void keyPressed() {
  if (key == 'w') isUpPressed = true;
  if (key == 'a') isLeftPressed = true;
  if (key == 'd') isRightPressed = true;
  if (key == 's') isShootPressed = true; 
  if (key == 'h') spaceship.hyperSpace();
}


public void keyReleased() {
  if (key == 'w') isUpPressed = false;
  if (key == 'a') isLeftPressed = false;
  if (key == 'd') isRightPressed = false;
  if (key == 's') isShootPressed = false;
}
