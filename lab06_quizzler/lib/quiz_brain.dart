import 'question.dart';
class QuizBrain {
  final questions = const [Question('Flutter uses the Dart programming language.', true), Question('A StatelessWidget manages mutable state internally.', false), Question('The Earth orbits the Sun.', true), Question('There are 100 minutes in an hour.', false), Question('A List can contain multiple elements.', true), Question('HTTP status 404 means success.', false), Question('A square has four equal sides.', true), Question('Flutter can only build Android apps.', false), Question('JSON is a data exchange format.', true), Question('The capital of Vietnam is Da Nang.', false)];
  int index=0;
  int get total=>questions.length;
  Question get current=>questions[index];
  bool check(bool value)=>current.answer==value;
  bool next(){if(index+1>=total) return false; index++; return true;}
  void reset()=>index=0;
}
