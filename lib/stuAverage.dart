
import 'package:dart_assignment_wk3_2/classDefine.dart';

void studentScoreAverage (List<StudentScore> students) {
  if (students.isEmpty) {
    print("학생 데이터가 없습니다.");
    return;
  }

  final total = students.map((s) => s.score).reduce((a, b) => a+b);

  final avg = total / students.length;

  print("전체 평균 점수: ${avg.toStringAsFixed(2)}");

}