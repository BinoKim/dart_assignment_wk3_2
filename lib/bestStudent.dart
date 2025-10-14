
import 'package:dart_assignment_wk3_2/classDefine.dart';

void printBestStudent (List<StudentScore> students) {
  if (students.isEmpty) {
    print("학생 데이터가 없습니다.");
    return;
  }

  final bestStudent = students.reduce((a, b) => a.score > b.score ? a:b);

  print("이름: ${bestStudent.name} (점수: ${bestStudent.score})");

}