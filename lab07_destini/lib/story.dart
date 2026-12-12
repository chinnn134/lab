class Choice {
  final String label; final int next; const Choice(this.label,this.next);
}
class Story {
  final String title,text; final List<Choice> choices;
  const Story(this.title,this.text,[this.choices=const []]);
}
