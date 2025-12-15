import 'package:flutter/material.dart';
// import 'package:flutter_nhom3_main/my_product.dart';
// import 'package:flutter_nhom3_main/my_home_page.dart'; //BaiTap1
// import 'package:flutter_nhom3_main/my_place.dart'; //BaiTap2
// import 'package:flutter_nhom3_main/my_classroom.dart'; //BaiTap3
// import 'my_phone.dart'; //BaiTap4
// import 'change_color_app.dart'; //BaiThucHanhSo0
// import 'counter_app.dart'; //BaiThucHanhSo1
// import 'login_form.dart'; //Form Dang Nhap
// import 'signup_form.dart'; //Form Dang Ky
// import 'tinh_bmi.dart'; //Tinh BMI
// import 'gui_phan_hoi.dart'; //Gui Phan Hoi
// import 'my_product.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_nhom3_main/my_product.dart';
// import 'package:flutter_nhom3_main/screen/news_list.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.orange,
//         scaffoldBackgroundColor: const Color(0xFFF5F5F5),
//       ),
//       home: const LoginFormApp(),
//     );
//   }
// }



import 'tong_hop.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Nhóm 3',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TongHopPage(),
    );
  }
}
