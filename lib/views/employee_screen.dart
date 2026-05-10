import 'package:assignment4/models/employee_model.dart';
import 'package:flutter/material.dart';

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  final TextEditingController _empIdController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _empIdController.dispose();
    _fullNameController.dispose();
    _genderController.dispose();
    _departmentController.dispose();
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _addEmployee() {
    if (_empIdController.text.trim().isEmpty ||
        _fullNameController.text.trim().isEmpty ||
        _genderController.text.trim().isEmpty ||
        _departmentController.text.trim().isEmpty ||
        _userNameController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    employees.add(
      Employee(
        empId: _empIdController.text.trim(),
        fullName: _fullNameController.text.trim(),
        gender: _genderController.text.trim(),
        department: _departmentController.text.trim(),
        userName: _userNameController.text.trim(),
        password: _passwordController.text.trim(),
      ),
    );

    _empIdController.clear();
    _fullNameController.clear();
    _genderController.clear();
    _departmentController.clear();
    _userNameController.clear();
    _passwordController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Employee added')));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employee Screen')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Add Employee',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _empIdController,
              decoration: const InputDecoration(
                labelText: 'emp_id',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _fullNameController,
              decoration: const InputDecoration(
                labelText: 'fullname',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _genderController,
              decoration: const InputDecoration(
                labelText: 'gender',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _departmentController,
              decoration: const InputDecoration(
                labelText: 'department',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _userNameController,
              decoration: const InputDecoration(
                labelText: 'user_name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _addEmployee,
              child: const Text('Add Employee'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Employee List',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            employees.isEmpty
                ? const Text('No employee added yet.')
                : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: employees.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final employee = employees[index];

                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('emp_id: ${employee.empId}'),
                              const SizedBox(height: 4),
                              Text('fullname: ${employee.fullName}'),
                              const SizedBox(height: 4),
                              Text('gender: ${employee.gender}'),
                              const SizedBox(height: 4),
                              Text('department: ${employee.department}'),
                              const SizedBox(height: 4),
                              Text('user_name: ${employee.userName}'),
                              const SizedBox(height: 4),
                              Text('password: ${employee.password}'),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
