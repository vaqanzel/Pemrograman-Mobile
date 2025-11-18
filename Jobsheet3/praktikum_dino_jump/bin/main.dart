import 'game_object.dart';
import 'dino.dart';
import 'cactus.dart';
import 'bird.dart';

void main() {
  // Create game objects
  var dino = Dino(0, 0);
  var cactus = Cactus(10, 0);
  var bird = Bird(15, 5);

  // Simulate game loop
  List<GameObject> gameObjects = [dino, cactus, bird];
  for (var obj in gameObjects) {
    obj.update();
    obj.render();
  }

  // Trigger specific behavior
  dino.jump();
}
