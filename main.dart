import 'package:flutter/material.dart';

class Student {
  String name;
  double? score;

  Student(this.name, this.score);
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
      theme: ThemeData.light(),
      home: const ClassGradeScreen(),
    );
  }
}

class ClassGradeScreen extends StatelessWidget {
  const ClassGradeScreen({super.key});

  String getRank(double? score) {
    if (score == null) return 'Chưa có điểm';
    if (score >= 8.0) return 'Giỏi';
    if (score >= 6.5) return 'Khá';
    if (score >= 5.0) return 'Trung bình';
    return 'Yếu';
  }

  Color getRankColor(double? score) {
    if (score == null) return Colors.grey;
    if (score >= 8.0) return Colors.green;
    if (score >= 6.5) return Colors.blue;
    if (score >= 5.0) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    List<Student> students = [
      Student('Nguyễn Văn An', 9.0),
      Student('Trần Thị Bình', 7.2),
      Student('Lê Minh Chi', null),
      Student('Phạm Quốc Dũng', 4.5),
      Student('Võ Thanh Em', 5.8),
    ];

    // Thuật toán tính toán bằng for + if
    double sum = 0;
    int validCount = 0;
    int gioicount = 0;
    int nullCount = 0;
    double maxScore = 0;

    for (int i = 0; i < students.length; i++) {
      double? s = students[i].score;
      if (s != null) {
        sum += s;
        validCount++;
        if (s >= 8.0) gioicount++;
        if (s > maxScore) maxScore = s;
      } else {
        nullCount++;
      }
    }

    double avgScore = validCount > 0 ? sum / validCount : 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: const Text('Bảng điểm lớp', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E3A8A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thẻ tổng quan màu xanh
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text('Điểm trung bình lớp', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(
                    avgScore.toStringAsFixed(2),
                    style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const Divider(color: Colors.white24, height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('Giỏi', '$gioicount'),
                      _buildStatItem('Chưa có điểm', '$nullCount'),
                      _buildStatItem('Cao nhất', '$maxScore'),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text(
              'DANH SÁCH - ${students.length} SINH VIÊN',
              style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Danh sách các thẻ sinh viên
            Expanded(
              child: ListView(
                children: [
                  for (var s in students)
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              const SizedBox(height: 4),
                              Text(
                                getRank(s.score),
                                style: TextStyle(color: getRankColor(s.score), fontSize: 12),
                              ),
                            ],
                          ),
                          Text(
                            s.score != null ? '${s.score}' : '—',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}