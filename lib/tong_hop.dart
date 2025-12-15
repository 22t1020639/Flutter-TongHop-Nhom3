import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// Import các bài tập
import 'login_form.dart';
import 'signup_form.dart';
import 'my_home_page.dart';
import 'my_place.dart';
import 'my_classroom.dart';
import 'my_phone.dart';
import 'my_product.dart';
import 'counter_app.dart';
import 'change_color_app.dart';
import 'tinh_bmi.dart';
import 'gui_phan_hoi.dart';
import 'screen/news_list.dart';

class TongHopPage extends StatelessWidget {
  const TongHopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tổng hợp bài tập Flutter'),
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            /// ===== HEADER =====
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 40),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Trần Văn Quốc Khánh',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  Text(
                    'MSV: 22T1020639 - Nhóm 3',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            /// ===== DANH SÁCH BÀI TẬP =====
            _buildItem(context, 'Form đăng nhập', const LoginFormApp()),
            _buildItem(context, 'Form đăng ký', const SignUpFormApp()),
            _buildItem(context, 'Bài tập Home Page', const MyHomePage()),
            _buildItem(context, 'Bài tập Place', const MyPlace()),
            _buildItem(context, 'Bài tập Classroom', const MyClassroom()),
            _buildItem(context, 'Bài tập Phone', const MyPhonePage()),
            _buildItem(context, 'Bài tập Product', const MyProduct()),
            _buildItem(context, 'Counter App', const CounterApp()),
            _buildItem(context, 'Change Color App', const ChangeColorApp()),
            _buildItem(context, 'Tính BMI', const TinhBMIApp()),
            _buildItem(context, 'Gửi phản hồi', const GuiPhanHoiApp()),
            _buildItem(context, 'News API', const NewsListScreen()),

            const Divider(),

            /// ===== GITHUB =====
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('Github cá nhân'),
              onTap: () async {
                const url = 'https://github.com/your-github-link';
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url));
                }
              },
            ),
          ],
        ),
      ),

      /// ===== BODY CÓ BACKGROUND LOGO =====
      body: Stack(
        children: [

          /// --- Logo trường làm nền ---
          Center(
            child: Opacity(
              opacity: 0.25,
              child: Image.asset('assets/images/logo_truong.png'),
            ),
          ),

          /// --- Nội dung chào mừng ---
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [

                  Icon(
                    Icons.flutter_dash,
                    size: 80,
                    color: Colors.blue,
                  ),

                  SizedBox(height: 20),

                  Text(
                    'Chào mừng đến với\nỨng dụng Flutter Nhóm 3',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    'Sinh viên: Trần Văn Quốc Khánh\n'
                    'MSV: 22T | Nhóm: 3\n\n'
                    'Học phần:\n'
                    'Lập trình ứng dụng cho các thiết bị di động',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),

                  SizedBox(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.menu, color: Colors.blue),
                      SizedBox(width: 8),
                      Text(
                        'Mở menu bên trái để chọn bài tập',
                        style: TextStyle(
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ===== HÀM DÙNG CHUNG CHO MENU =====
  Widget _buildItem(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      leading: const Icon(Icons.arrow_right),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}
