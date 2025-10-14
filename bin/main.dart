import 'dart:io';
import 'package:dart_assignment_wk3_2/classDefine.dart';
import 'package:dart_assignment_wk3_2/findStudent.dart';
import 'package:dart_assignment_wk3_2/loadData.dart';
import 'package:dart_assignment_wk3_2/saveResults.dart';

void main() {
  List<StudentScore> student = loadStudentData("students.txt");

  StudentScore? stuInfo = findStudentScore(student);

  if (stuInfo != null) {
    stuInfo.showInfo();
  
    saveResults("results.txt", "이름: ${stuInfo.name}, 점수: ${stuInfo.score}");
  }
}
