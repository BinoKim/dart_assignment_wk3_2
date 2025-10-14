import 'dart:io';
import 'package:dart_assignment_wk3_2/bestStudent.dart';
import 'package:dart_assignment_wk3_2/classDefine.dart';
import 'package:dart_assignment_wk3_2/findStudent.dart';
import 'package:dart_assignment_wk3_2/loadData.dart';
import 'package:dart_assignment_wk3_2/saveResults.dart';
import 'package:dart_assignment_wk3_2/stuAverage.dart';

void main() {
  List<StudentScore> student = loadStudentData("students.txt");

  while (true) {
    print("\n메뉴를 선택하세요: ");
    print("1. 우수생 출력\n");
    print("2. 전체 평균 점수 출력\n");
    print("3. 종료\n");

    stdout.write("입력: ");
    String? input = stdin.readLineSync();

    if (input == "1") {
      printBestStudent(student);
    } else if (input == "2") {
      studentScoreAverage(student);
    } else if (input == "3") {
      print("프로그램을 종료합니다.");
      break;
    } else {
      print("잘못된 입력입니다. 다시 선택해주세요.");
    }

  }

}
/*
  StudentScore? stuInfo = findStudentScore(student);

  if (stuInfo != null) {
    stuInfo.showInfo();
  
    saveResults("results.txt", "이름: ${stuInfo.name}, 점수: ${stuInfo.score}");
  }
  
}*/
