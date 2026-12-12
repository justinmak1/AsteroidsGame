class Bullet extends Floater
{
    public Bullet(Spaceship theShip)
    {
        myCenterX = theShip.getCenterX();
        myCenterY = theShip.getCenterY();
        myXspeed = theShip.getXspeed();
        myYspeed = theShip.getYspeed();
        myPointDirection = theShip.getPointDirection();
        accelerate(6.0); // Give it a push so it shoots out
        
        myColor = color(255, 255, 0); // Yellow bullets
    }

    // Override show() to make them circles instead of polygons
    public void show()
    {
        fill(myColor);
        noStroke();
        ellipse((float)myCenterX, (float)myCenterY, 5, 5);
    }

    public double getCenterX() { return myCenterX; }
    public double getCenterY() { return myCenterY; }
}
