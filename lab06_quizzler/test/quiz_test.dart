import 'package:flutter_test/flutter_test.dart';
import 'package:lab06_quizzler/quiz_brain.dart';
void main(){test('Quiz bounds and reset',(){final q=QuizBrain(); expect(q.total,10); expect(q.check(true),isTrue); for(var i=0;i<9;i++){expect(q.next(),isTrue);} expect(q.next(),isFalse); q.reset(); expect(q.index,0);});}
