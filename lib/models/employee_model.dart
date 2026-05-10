class Employee {
  const Employee({
    required this.empId,
    required this.fullName,
    required this.gender,
    required this.department,
    required this.userName,
    required this.password,
  });

  final String empId;
  final String fullName;
  final String gender;
  final String department;
  final String userName;
  final String password;
}

final List<Employee> employees = <Employee>[];
