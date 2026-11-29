import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/screens/favorite_screen.dart';
import 'package:pocket_market_module_a_refactor/screens/home_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: page,
        children: [HomeScreen(), FavoriteScreen()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: bgColor,
        type: .fixed,
        selectedItemColor: primary,
        unselectedItemColor: Colors.grey.shade700,
        currentIndex: page,
        onTap: (value) {
          if (value == 0 || value == 1) {
            setState(() {
              page = value;
            });
          } else {
            showToast('${value == 2 ? '알림' : '마이'}탭은 준비중입니다');
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: icon(
              'ic_home',
              c: page == 0 ? primary : Colors.grey.shade700,
            ),
            label: '홈',
          ),
          BottomNavigationBarItem(
            icon: icon(
              'ic_heart',
              c: page == 1 ? primary : Colors.grey.shade700,
            ),
            label: '관심',
          ),
          BottomNavigationBarItem(
            icon: icon('ic_bell', c: Colors.grey.shade700),
            label: '알림',
          ),
          BottomNavigationBarItem(
            icon: icon('ic_user', c: Colors.grey.shade700),
            label: '마이',
          ),
        ],
      ),
    );
  }
}
