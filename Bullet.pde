class Bullet extends Floater
{
public Bullet(Spaceship theShip)
{
    myCenterX = theShip.getCenterX();
    myCenterY = theShip.getCenterY();
    myXspeed = theShip.getXspeed();
    myYspeed = theShip.getYspeed();
    myPointDirection = theShip.getPointDirection();
    
    // Move bullet away from ship before accelerating
    myCenterX += Math.cos(myPointDirection * Math.PI / 180) * 20;
    myCenterY += Math.sin(myPointDirection * Math.PI / 180) * 20;
    
    accelerate(6.0);
    myColor = color(255, 255, 0);
}
}
