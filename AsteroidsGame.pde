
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

    // Draw stars
    for (int i = 0; i < nightSky.length; i++)
    {
        nightSky[i].show();
    }

    // Move and show spaceship
    bob.move();
    bob.show();

    // Move and show bullets
    for (int i = bullets.size() - 1; i >= 0; i--)
    {
        Bullet b = bullets.get(i);
        b.move();
        b.show();
    }

    // Move and show asteroids
    for (int i = rocks.size() - 1; i >= 0; i--)
    {
        Asteroid a = rocks.get(i);
        a.move();
        a.show();
    }

    // Check collisions between spaceship and asteroids
    for (int i = rocks.size() - 1; i >= 0; i--)
    {
        Asteroid a = rocks.get(i);

        if (dist((float)bob.getCenterX(),
                 (float)bob.getCenterY(),
                 (float)a.getCenterX(),
                 (float)a.getCenterY()) < 20)
        {
            rocks.remove(i);
        }
    }

    // Check collisions between bullets and asteroids
    for (int i = rocks.size() - 1; i >= 0; i--)
    {
        Asteroid a = rocks.get(i);

        for (int j = bullets.size() - 1; j >= 0; j--)
        {
            Bullet b = bullets.get(j);

            float distance = dist(
                (float)b.getCenterX(),
                (float)b.getCenterY(),
                (float)a.getCenterX(),
                (float)a.getCenterY()
            );

            if (distance < 15)
            {
                rocks.remove(i);
                bullets.remove(j);
                break;
            }
        }
    }
}

public void keyPressed()
{
    if (key == 'a')
    {
        bob.turn(-15);
    }

    if (key == 'd')
    {
        bob.turn(15);
    }

    if (key == 'w')
    {
        bob.accelerate(0.2);
    }

    if (key == 's')
    {
        bob.accelerate(-0.2);
    }

    if (key == 'h')
    {
        bob.hyperspace();
    }

    if (key == ' ')
    {
        bullets.add(new Bullet(bob));
    }
}
