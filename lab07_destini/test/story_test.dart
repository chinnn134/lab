import 'package:flutter_test/flutter_test.dart';
import 'package:lab07_destini/story_brain.dart';
void main(){test('Branches and restart',(){final s=StoryBrain(); s.choose(1); s.choose(3); expect(s.current.choices,isEmpty); s.restart(); s.choose(2); s.choose(5); expect(s.current.title,'River village');});}
