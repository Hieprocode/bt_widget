import 'package:flutter/material.dart';

class Screen01 extends StatelessWidget {
  const Screen01({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          ClipPath(
            clipper: BottomCurveClipper(),
            child: Container(
              height: screenHeight * 0.55,
              decoration: const BoxDecoration(color: Colors.green),
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center, // Căn giữa nội dung
                crossAxisAlignment:
                    CrossAxisAlignment.stretch, // Kéo dài button
                children: [
                  const Text(
                    'Complete your grocery need easily',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Get Started',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          Icons.arrow_right_alt,
                          size: 24,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Thêm class này vào cuối file screen_01.dart
class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // Path là đối tượng để chúng ta vẽ nên hình dạng
    final path = Path();

    // 1. Bắt đầu vẽ từ góc trên bên trái (mặc định)
    // 2. Đi thẳng xuống gần hết cạnh trái
    path.lineTo(0, size.height - 40);

    // 3. Vẽ một đường cong lượn xuống đến cạnh phải
    path.quadraticBezierTo(
      size.width / 2, // Điểm điều khiển ở giữa chiều rộng và dưới cùng
      size.height, // -> tạo ra một đường cong lõm xuống
      size.width, // Điểm kết thúc ở hết chiều rộng
      size.height - 40, // và ở vị trí tương tự cạnh trái
    );

    // 4. Đi thẳng lên góc trên bên phải
    path.lineTo(size.width, 0);

    // 5. Đóng đường vẽ lại
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    // Trả về false vì hình dạng của chúng ta là cố định, không cần vẽ lại
    return false;
  }
}
