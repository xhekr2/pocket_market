import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 8,
          children: [
            Image.asset('assets/app_icon.png', height: 35),
            Text('Pocket Market', style: TextStyle(fontWeight: .bold)),
          ],
        ),
      ),
    );
  }
}
