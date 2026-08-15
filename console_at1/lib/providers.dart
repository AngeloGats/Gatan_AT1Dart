import 'package:riverpod/riverpod.dart';

import 'controllers/my_controller.dart';
import 'controllers/student_controller.dart';
import 'data/sample_students.dart';
import 'models/student.dart';
import 'services/api_service.dart';
import 'services/logger_service.dart';
import 'services/student_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());
final loggerServiceProvider = Provider<LoggerService>((ref) => LoggerService());

final studentsProvider = Provider<List<Student>>((ref) => sampleStudents);

final studentServiceProvider = Provider<StudentService>((ref) {
  final students = ref.watch(studentsProvider);
  return StudentService(students);
});

final studentControllerProvider = Provider<StudentController>((ref) {
  final studentService = ref.read(studentServiceProvider);
  final logger = ref.read(loggerServiceProvider);
  return StudentController(studentService, logger);
});

final myControllerProvider = Provider<MyController>((ref) {
  final apiService = ref.read(apiServiceProvider);
  final loggerService = ref.read(loggerServiceProvider);
  return MyController(apiService, loggerService);
});

final studentCountProvider = Provider<int>((ref) {
  final students = ref.watch(studentsProvider);
  return students.length;
});

final studentByIdProvider = Provider.family<Student?, String>((ref, studentId) {
  final students = ref.watch(studentsProvider);
  for (final student in students) {
    if (student.studentId == studentId) {
      return student;
    }
  }
  return null;
});