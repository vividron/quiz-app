class QuizQuestion{
  const QuizQuestion(this.ques, this.answers);
  final String ques;
  final List<String> answers;

  List<String> getShuffledList(){
    List<String> temp = List.of(answers);
    temp.shuffle();
    return temp;
  }
}