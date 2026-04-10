import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StudentProfilePage(),
    );
  }
}

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  // Dữ liệu mẫu
  final String studentName = "Bùi Duy Khánh";
  final String studentId = "MSV - 1671020158";
  final double gpa = 3.6;
  final int credits = 120;
  final String avatarUrl = "https://i.pravatar.cc/300"; // Ảnh đại diện mẫu

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ========== 1. SCAFFOLD ==========
      backgroundColor: Colors.grey[100], // backgroundColor
      appBar: AppBar(
        // appBar
        title: const Text("Hồ sơ sinh viên"),
        centerTitle: true,
        actions: [
          // ========== 14. ICONBUTTON ==========
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              print("Đã thích hồ sơ");
            },
            iconSize: 28, // iconSize
            color: Colors.red, // color
          ),
        ],
      ),
      // body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          // ========== 3. COLUMN ==========
          crossAxisAlignment: CrossAxisAlignment.start, // crossAxisAlignment
          children: [
            // ========== 4. STACK ==========
            Stack(
              alignment: Alignment.bottomCenter, // alignment
              children: [
                // Hình ảnh (sử dụng Container để bo góc và hiển thị ảnh)
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      // ========== 7. IMAGE ==========
                      image: NetworkImage(avatarUrl), // NetworkImage
                      fit: BoxFit.cover, // fit
                    ),
                  ),
                ),
                // Lớp phủ văn bản (Text) nằm dưới cùng
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: Text(
                    // ========== 6. TEXT ==========
                    studentName, // data
                    textAlign: TextAlign.center, // textAlign
                    style: const TextStyle(
                      fontSize: 26, // fontSize > 20
                      color: Colors.white, // color
                      fontWeight: FontWeight.bold, // fontWeight
                    ),
                  ),
                ),
                // ========== 10. ALIGN ==========
                const Align(
                  alignment: Alignment.topRight, // alignment
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Icon(Icons.verified, color: Colors.blue, size: 32),
                  ),
                ),
              ],
            ),

            // ========== 12. SIZEDBOX (khoảng cách) ==========
            const SizedBox(height: 20), // height
            // ========== 2. ROW ==========
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround, // mainAxisAlignment
              children: [
                _buildInfoCard("Điểm TB", gpa.toString()),
                _buildInfoCard("Tín chỉ", credits.toString()),
                _buildInfoCard("Xếp loại", "Giỏi"),
              ],
            ),

            const SizedBox(height: 24),

            // Thông tin cá nhân - Card chứa ListTile
            // ========== 9. CARD ==========
            Card(
              elevation: 10, // elevation
              color: Colors.blue.shade50, // color
              child: ListTile(
                // ========== 15. LISTTILE ==========
                leading: const Icon(
                  Icons.person,
                  color: Colors.blue,
                ), // leading
                title: const Text(
                  "Thông tin cá nhân",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text("$studentName - $studentId"), // subtitle
                trailing: const Icon(Icons.arrow_forward_ios), // trailing
              ),
            ),

            const SizedBox(height: 10),

            // Thông tin học vấn
            Card(
              elevation: 8,
              color: Colors.green.shade50,
              child: ListTile(
                leading: const Icon(Icons.school, color: Colors.green),
                title: const Text(
                  "Thông tin học vấn",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Khoa Công nghệ thông tin"),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 10),

            // Địa chỉ liên hệ
            Card(
              elevation: 6,
              color: Colors.orange.shade50,
              child: ListTile(
                leading: const Icon(Icons.location_on, color: Colors.orange),
                title: const Text(
                  "Địa chỉ liên hệ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("123 Đường ABC, Quận 1, TP.HCM"),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),

            const SizedBox(height: 24),

            // ========== 13. TEXTFIELD ==========
            TextField(
              decoration: InputDecoration(
                labelText: "Mật khẩu bảo vệ hồ sơ", // labelText
                hintText: "Nhập mật khẩu để chỉnh sửa", // hintText
                border: const OutlineInputBorder(),
              ),
              obscureText: true, // obscureText
            ),

            const SizedBox(height: 24),

            // Thông tin thêm (tiêu đề)
            const Text(
              "Thông tin thêm",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // ========== 5. LISTVIEW (cuộn ngang) ==========
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal, // scrollDirection
                children: List.generate(10, (index) {
                  // children: 10 phần tử
                  return Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Chip(
                      avatar: CircleAvatar(
                        backgroundColor: Colors.blue.shade700,
                        child: Text('${index + 1}'),
                      ),
                      label: Text('Mục ${index + 1}'),
                      backgroundColor: Colors.grey.shade200,
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 20),

            // ========== 8. CONTAINER ==========
            Container(
              width: double.infinity, // width
              height: 50, // height
              margin: const EdgeInsets.symmetric(vertical: 8), // margin
              decoration: BoxDecoration(
                color: Colors.purple.shade100, // decoration color
                borderRadius: BorderRadius.circular(15), // borderRadius
              ),
              child: Center(
                child: Text(
                  "Container có bo góc & margin",
                  style: TextStyle(color: Colors.purple.shade900),
                ),
              ),
            ),

            // ========== 11. PADDING ==========
            Padding(
              padding: const EdgeInsets.all(16.0), // padding all
              child: Text(
                "Đây là văn bản được đệm với Padding.all(16)",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.shade700,
                ),
              ),
            ),

            // IconButton bổ sung (ngoài AppBar)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.thumb_up),
                  onPressed: () {},
                  iconSize: 32,
                  color: Colors.blue,
                ),
                const SizedBox(width: 30),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {},
                  iconSize: 32,
                  color: Colors.green,
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget hỗ trợ tạo ô thông tin điểm / tín chỉ
  Widget _buildInfoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
