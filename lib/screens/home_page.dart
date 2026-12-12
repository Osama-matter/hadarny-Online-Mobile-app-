import 'package:flutter/material.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 1) المتغيرات

  // رقم العنصر المنوّر في الشريط السفلي
  int selectedIndex = 4;


  final Color navy = Color(0xFF142850);
  final Color blue = Color(0xFF1787C9);
  final Color lightBlue = Color(0xFFDDEFFD);
  final Color cardColor = Color(0xFFF8F9FE);
  final Color borderColor = Color(0xFFE4EBF5);
  final Color pageColor = Color(0xFFFAFCFF);



  // 2) الدوال

  // تسجيل الخروج والرجوع لصفحة اللوجن
  void logout() { 
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Directionality(
          textDirection: TextDirection.rtl,
          child: LoginPage(),
        ),
      ),
    );
  }



  // شكل أي كارت أبيض: لون وحواف وإطار وظل
  BoxDecoration cardStyle(Color color) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: borderColor),
      boxShadow: [
        BoxShadow(
          color: Color(0x141787C9),
          blurRadius: 14,
          offset: Offset(0, 6),
        ),
      ],
    );
  }



  // مربع أيقونة في الشريط العلوي
  Widget iconBox(IconData icon, Color color) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Color(0xCCFFFFFF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }



  // عنوان أي سكشن: كلمة كبيرة على اليمين وحاجة صغيرة على الشمال
  Widget sectionTitle(String title, Widget side) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        side,
      ],
    );
  }



  // لينك أزرق وجنبه سهم
  Widget blueLink(String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: blue,
          ),
        ),
        Icon(Icons.chevron_right, size: 20, color: blue),
      ],
    );
  }



  // كارت من كارتين الإجراءات السريعة
  Widget quickCard(IconData icon, String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: cardStyle(cardColor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 32, color: blue),
            ),
            SizedBox(height: 18),
            Text(
              title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(fontSize: 12, color: Color(0xFF3D4F73)),
            ),
          ],
        ),
      ),
    );
  }



  // كارت من الستة بتوع خدمات الطالب
  Widget serviceCard(IconData icon, Color color, String title, String subtitle,
      {Color subColor = const Color(0xFF3D4F73), double subSize = 12}) {
    return Expanded(
      child: Container(
        height: 136,
        padding: EdgeInsets.symmetric(horizontal: 6),
        decoration: cardStyle(cardColor),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.2,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),
            SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: subSize,
                fontWeight: FontWeight.bold,
                color: subColor,
              ),
            ),
          ],
        ),
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    // الصفحة كلها من اليمين للشمال
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: pageColor,



        // القائمة الجانبية اللي بيفتحها زرار القائمة
        endDrawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: navy),
                child: Image.asset('assets/images/logo.png'),
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('تسجيل الخروج'),
                onTap: logout,
              ),
            ],
          ),
        ),



        // زرار الـ QR الدايري اللي في النص
        floatingActionButton: SizedBox(
          width: 62,
          height: 62,
          child: FloatingActionButton(
            onPressed: () {},
            backgroundColor: Color(0xFF2874FE),
            shape: CircleBorder(),
            child: Icon(Icons.qr_code_2, color: Colors.white, size: 36),
          ),
        ),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.centerDocked,



        // الشريط السفلي (كارت أبيض عايم)
        bottomNavigationBar: Container(
          margin: EdgeInsets.fromLTRB(12, 0, 12, 8),
          decoration: cardStyle(Colors.white),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            currentIndex: selectedIndex,
            selectedItemColor: Color(0xFF168EF0),
            unselectedItemColor: navy,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined),
                label: 'الإعدادات',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                label: 'حسابي',
              ),
              BottomNavigationBarItem(icon: SizedBox(), label: ''),
              BottomNavigationBarItem(
                icon: Icon(Icons.access_time),
                label: 'السجل',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
            ],
          ),
        ),



        // الخلفية: أزرق من فوق ويدوب في الأبيض
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF8FD6FD), Color(0xFFCCEDFF), pageColor],
              stops: [0.0, 0.2, 0.4],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(16, 10, 16, 36),
              child: Column(
                children: [



                  // الشريط العلوي: التنبيهات والواي فاي، العنوان، القائمة
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          iconBox(Icons.notifications_none, navy),
                          SizedBox(width: 10),
                          iconBox(Icons.wifi, Color(0xFF0E9F6E)),
                        ],
                      ),
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: Color(0xFF0B2A5B),
                            child: Padding(
                              padding: EdgeInsets.all(4),
                              child: Image.asset('assets/images/logo.png'),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'الرئيسية',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: navy,
                            ),
                          ),
                        ],
                      ),
                      Builder(
                        builder: (context) => GestureDetector(
                          onTap: () {
                            Scaffold.of(context).openEndDrawer();
                          },
                          child: iconBox(Icons.notes, navy),
                        ),
                      ),
                    ],
                  ),



                  SizedBox(height: 18),



                  // كارت الطالب: الاسم والإيميل والفرقة
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: cardStyle(Colors.white),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'اسامه احمد السيد\nمحمد مطر',
                          style: TextStyle(
                            fontSize: 26,
                            height: 1.3,
                            fontWeight: FontWeight.bold,
                            color: navy,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '325254512@sha.edu.eg',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(fontSize: 16, color: navy),
                        ),
                        Divider(height: 28, color: borderColor),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'الفرقة الثالثة : نظم معلومات',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: blue,
                              ),
                            ),
                            blueLink('تفاصيل الملف'),
                          ],
                        ),
                      ],
                    ),
                  ),



                  SizedBox(height: 22),



                  // عنوان الإجراءات السريعة
                  sectionTitle(
                    'الإجراءات السريعة',
                    Text(
                      'بلمسة واحدة',
                      style: TextStyle(fontSize: 13, color: Color(0xFF3D4F73)),
                    ),
                  ),



                  SizedBox(height: 12),



                  // كارتين: مسح QR والتسجيل الذاتي
                  Row(
                    children: [
                      quickCard(
                        Icons.qr_code_scanner,
                        'مسح رمز QR',
                        'تسجيل الحضور في القاعة',
                      ),
                      SizedBox(width: 14),
                      quickCard(
                        Icons.person_add_alt,
                        'التسجيل الذاتي',
                        'تسجيل الدخول بالرمز',
                      ),
                    ],
                  ),



                  SizedBox(height: 22),



                  // عنوان خدمات الطالب
                  sectionTitle('خدمات الطالب', blueLink('عرض الكل')),



                  SizedBox(height: 12),



                  // الصف الأول من الخدمات
                  Row(
                    children: [
                      serviceCard(
                        Icons.leaderboard_outlined,
                        Color(0xFF0E9F6E),
                        'نسبة الحضور',
                        '94.88%',
                        subColor: Color(0xFF0E9F6E),
                        subSize: 17,
                      ),
                      SizedBox(width: 10),
                      serviceCard(
                        Icons.phone_android,
                        blue,
                        'حضور QR',
                        'للمحاضرات',
                      ),
                      SizedBox(width: 10),
                      serviceCard(
                        Icons.calendar_today_outlined,
                        blue,
                        'التسجيل\nالذاتي',
                        'المجدول',
                      ),
                    ],
                  ),



                  SizedBox(height: 12),



                  // الصف التاني من الخدمات
                  Row(
                    children: [
                      serviceCard(
                        Icons.menu_book_outlined,
                        Color(0xFFF5A623),
                        'المناهج\nوالكتب',
                        '4 سنوات',
                      ),
                      SizedBox(width: 10),
                      serviceCard(
                        Icons.description_outlined,
                        Color(0xFFEC407A),
                        'كشف الدرجات',
                        'الفصل الأول',
                      ),
                      SizedBox(width: 10),
                      serviceCard(
                        Icons.groups_outlined,
                        blue,
                        'سناتر\nالمجموعات',
                        'القاعات',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}