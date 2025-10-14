
class Score {
  int score;

  Score(this.score);

  void showInfo () {
    print("점수: $score");
  }
}

class StudentScore extends Score {
  String name;

  StudentScore(this.name, super.score);

  @override
  void showInfo() {
    print("이름: $name, 점수: $score");
  }
}

