import 'dart:io';
import 'package:dart_assignment_wk3_2/classDefine.dart';
 

List<StudentScore> loadStudentData (String filePath) {
  List<StudentScore> studentList = [];

  try {
    final file = File(filePath);
    final lines = file.readAsLinesSync();

    for (var line in lines) {
      final parts = line.split(',');
      
      if (parts.length != 2) throw FormatException("잘못된 데이터 형식: $line");

      String name = parts[0];
      int score = int.parse(parts[1]);

      studentList.add(StudentScore(name, score));
    }
  } catch (e) {
    print("학생 데이터를 불러오는 데 실패했습니다: $e");
    exit(1);
  }
return studentList;
  
}