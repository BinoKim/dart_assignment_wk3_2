
import 'package:dart_assignment_wk3_2/classDefine.dart';
import 'dart:io';

StudentScore? findStudentScore (List<StudentScore> students) {
  while (true) {
    stdout.write("어떤 학생의 점수를 확인 하시겠습니까? ");
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print("잘못된 학생 이름을 입력 하셨습니다. 다시 입력해주세요.");
      continue;
    }

    final student = students.where((s) => s.name == input).toList();
    if (student.isNotEmpty) {
      return student.first;
    } else {
      print("잘못된 학생 이름을 입력하셨습니다. 다시 입력해주세요.");
    }
  }
}