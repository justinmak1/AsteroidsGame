
class Bullet extends Floater
{
    public Bullet(Spaceship theShip)
    {
        myCenterX = theShip.getCenterX();
        myCenterY = theShip.getCenterY();

        myXspeed = theShip.getXspeed();
        myYspeed = theShip.getYspeed();

        myPointDirection = theShip.getPointDirection();

        // Move bullet slightly in front of spaceship
        myCenterX += Math.cos(myPointDirection * Math.PI / 180) * 20;
        myCenterY += Math.sin(myPointDirection * Math.PI / 180) * 20;

        // Give bullet shooting speed
        accelerate(6.0);

        myColor = color(255, 255, 0);
    }

    public void show()
    {
        fill(myColor);
        noStroke();
        ellipse((float)myCenterX, (float)myCenterY, 5, 5);
    }
}
