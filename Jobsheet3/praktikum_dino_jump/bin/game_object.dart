abstract class GameObject {
  double x, y;
  GameObject(this.x, this.y);

  void render();
  void update();
}

// Abstract class for obstacles
abstract class Obstacle extends GameObject {
  Obstacle(double x, double y) : super(x, y);

  void move();
}