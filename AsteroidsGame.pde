Spaceship bob;
Star[] nightSky = new Star[200];
ArrayList<Asteroid> rocks;
ArrayList<Bullet> bullets; // 1. Add the bullet list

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
    
    bullets = new ArrayList<Bullet>(); // 2. Initialize it empty
}

public void draw()
{
    background(0);
    for (int i = 0; i < nightSky.length; i++)
    {
        nightSky[i].show();
    }
    
    bob.move();
    bob.show();

    // 3. Move and show all bullets
    for (int i = bullets.size() - 1; i >= 0; i--)
    {
        Bullet b = bullets.get(i);
        b.move();
        b.show();
    }

    // 4. Move and show Asteroids + Check for collisions
    for (int i = rocks.size() - 1; i >= 0; i--)
    {
        Asteroid a = rocks.get(i);
        
        // Check collision with Spaceship
        if (dist((float)bob.getCenterX(), (float)bob.getCenterY(), (float)a.getCenterX(), (float)a.getCenterY()) < 20)
        {
            rocks.remove(i);
            continue; // Skip to next asteroid
        }
        
        // Check collision with Bullets (Nested Loop!)
        for (int j = bullets.size() - 1; j >= 0; j--)
        {
            Bullet b = bullets.get(j);
            if (dist((float)b.getCenterX(), (float)b.getCenterY(), (float)a.getCenterX(), (float)a.getCenterY()) < 15)
            {
                bullets.remove(j);
                rocks.remove(i);
                break; // Stop checking bullets because this asteroid is destroyed!
            }
        }
        
        // Only move/show if it wasn't removed
        if (rocks.contains(a)) {
            a.move();
            a.show();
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
    
    // 5. Shoot a bullet on Spacebar
    if (key == ' ') { bullets.add(new Bullet(bob)); }
}
