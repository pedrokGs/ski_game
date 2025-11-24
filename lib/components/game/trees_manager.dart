import 'package:flame/components.dart';
import 'package:jogo_ski/components/game/trees.dart';

class TreesManager extends Component {
  late Trees tree1;
  late Trees tree2;

  @override
  Future<void> onLoad() async {
    tree1 = Trees()..position = Vector2(0, 100);
    tree2 = Trees()..position = Vector2(tree1.width, 100);

    add(tree1);
    add(tree2);
  }

  @override
  void update(double dt) {
    super.update(dt);

    const speed = 100;

    tree1.x -= speed * dt;
    tree2.x -= speed * dt;

    if (tree1.x + tree1.width < 0) {
      tree1.x = tree2.x + tree2.width;
    }

    if (tree2.x + tree2.width < 0) {
      tree2.x = tree1.x + tree1.width;
    }
  }
}
