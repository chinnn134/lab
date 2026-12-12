import 'story.dart';
class StoryBrain {
  final nodes=const [
    Story('The forest trail','Night is approaching. You find two paths through a forest. One leads toward a light; the other follows a river.',[Choice('Follow the light',1),Choice('Follow the river',2)]),
    Story('A mountain cabin','A friendly guide opens the cabin door and offers a map.',[Choice('Trust the guide',3),Choice('Continue alone',4)]),
    Story('The old bridge','A wooden bridge crosses the river. A sign points toward a village.',[Choice('Cross the bridge',5),Choice('Return to the light',1)]),
    Story('Safe arrival','The guide takes you to a village where you rest safely. You win!'),
    Story('A long night','You lose the trail but shelter until sunrise. Adventure complete.'),
    Story('River village','You cross carefully and reach a village. You win!'),
  ];
  int index=0; Story get current=>nodes[index];
  void choose(int next){if(current.choices.any((choice)=>choice.next==next)) index=next;}
  void restart()=>index=0;
}
