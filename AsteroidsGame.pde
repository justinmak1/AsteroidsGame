Spaceship bob;
Star[] nightSky = new Star[200];
ArrayList<Asteroid> rocks;
ArrayList<Bullet> bullets;

public void setup()
{
    size(500, 500);
    bob = new Spaceship();
    
    for (int i = 0; i < nightSky.length; i++)
    {
        nightSky[i] = new Star();
    }
    
    rocks = new ArrayList<Asteroid>();
    for (int i = 0; i < 5; i++)
    {
        rocks.add(new Asteroid());
    }
    
    bullets = new ArrayList<Bullet>();
}

public void draw()
{
    background(0);
    
    // 1. Draw Stars
    for (int i = 0; i < nightSky.length; i++)
    {
        nightSky[i].show();
    }
    
    // 2. Move & Draw Ship
    bob.move();
    bob.show();

    // 3. Move & Draw Bullets
    for (int i = bullets.size() - 1; i >= 0; i--)
    {
        Bullet b = bullets.get(i);
        b.move();
        b.show();
    }

    // 4. Move & Draw Asteroids (Ship collision only)
    for (int i = rocks.size() - 1; i >= 0; i--)
    {
        Asteroid a = rocks.get(i);
        
        if (dist((float)bob.getCenterX(), (float)bob.getCenterY(), (float)a.getCenterX(), (float)a.getCenterY()) < 20)
        {
            rocks.remove(i);
        }
        else
        {
            a.move();
            a.show();
        }
    }

    // 5. Bullet-Asteroid collisions
    // We loop over bullets first, then check against asteroids.
    // If we hit, we remove the bullet and set the asteroid's position off-screen 
    // so it "disappears" without crashing the loop.
    for (int j = bullets.size() - 1; j >= 0; j--)
    {
        Bullet b = bullets.get(j);
        for (int i = rocks.size() - 1; i >= 0; i--)
        {
            Asteroid a = rocks.get(i);
            if (dist((float)b.getCenterX(), (float)b.getCenterY(), (float)a.getCenterX(), (float)a.getCenterY()) < 15)
            {
                bullets.remove(j);      // Remove bullet safely
                a.myCenterX = 9999;     // Move asteroid off-screen
                a.myCenterY = 9999;     // It will no longer be visible or collide
                break;                  // Stop checking this bullet
            }
        }
    }
}
public void keyPressed()
{
    if (key == 'a') { bob.turn(-15); }
    if (key == 'd') { bob.turn(15); }
    if (key == 'w') { bob.accelerate(0.2); }
    if (key == 's') { bob.accelerate(-0.2); }
    if (key == 'h') { bob.hyperspace(); }
    
    if (key == ' ') { bullets.add(new Bullet(bob)); }
}
