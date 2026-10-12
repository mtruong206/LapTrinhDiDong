import 'package:flutter/material.dart';

class Student {
  String name;
  String? email;
  String? phone;
  Student(this.name, this.email, this.phone);
}
void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // luon dung giao dien trang
      theme: ThemeData.light(),
      home: const StudentListScreen(),
    );
  }
}

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // tao list
    List<Student> students = [
      Student ('Nguyễn Minh Trường ', 'truongnm0307@ut.edu.vn', '0858031202'),
      Student ('Nguyễn Văn Nguyên', null,'0368302934'),
      Student ('Nguyễn Thiên Ân', 'an123@ut.edu.vn',null),
      Student ('Nguyễn Hoàng Thương',null, null),
      Student ( ' Võ Thành Trung','trung333@ut.edu.vn', '0987654398'),
    ];

    // dung for de xem ai thieu email
    int missingEmailCount = 0;
    for (int i = 0; i < students.length; i++) {
      if (students[i].email == null) {
        missingEmailCount++;
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text(
          'Danh sách sinh viên',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E3A8A), // Màu xanh navy
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  // dung for de tao ten sv
                  for (var student in students)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12.0),
                      padding: const EdgeInsets.all(14.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ten sv
                          Text(
                            student.name,
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15.0,
                            ),
                          ),
                          const SizedBox(height: 6.0),

                          // email
                          Row(
                            children: [
                              const Text(
                                'Email: ',
                                style: TextStyle(color: Colors.grey, fontSize: 13.0),
                              ),
                              // dung ?? de xu ly null
                              Text(
                                student.email ?? 'Chưa cập nhật',
                                style: TextStyle(
                                  fontSize: 13.0,
                                  color: student.email == null ? Colors.redAccent : Colors.grey[700],
                                  fontStyle: student.email == null ? FontStyle.italic : FontStyle.normal,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4.0),

                          //  SĐT
                          Row(
                            children: [
                              const Text(
                                'SĐT: ',
                                style: TextStyle(color: Colors.grey, fontSize: 13.0),
                              ),
                              Text(
                                student.phone ?? 'Chưa cập nhật',
                                style: TextStyle(
                                  fontSize: 13.0,
                                  color: student.phone == null ? Colors.redAccent : Colors.grey[700],
                                  fontStyle: student.phone == null ? FontStyle.italic : FontStyle.normal,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 8.0),

            // hien thi thong tin tong ket
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tổng: ${students.length} sinh viên',
                    style: const TextStyle(
                      color: Colors.black87,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0,
                    ),
                  ),
                  Row(
                    children: [
                      const Text(
                        'Thiếu email: ',
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.0,
                        ),
                      ),
                      Text(
                        '$missingEmailCount',
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 20.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}