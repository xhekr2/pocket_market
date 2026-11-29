import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/screens/sign_up_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: const .all(16),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            image('logo_color', h: 80),
            Text(
              'Pocket Market',
              style: TextStyle(fontSize: 24, fontWeight: .bold),
            ),
            const SizedBox(height: 40),
            const Row(
              children: [
                Text(
                  '이메일',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: title,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: email,
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                prefixIcon: Padding(
                  padding: const .all(12),
                  child: icon('ic_mail', c: onSecondary),
                ),
                hintText: 'email@example.com',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
            const SizedBox(height: 15),
            const Row(
              children: [
                Text(
                  '비밀번호',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: title,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: pass,
              obscureText: obscure,
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                prefixIcon: Padding(
                  padding: const .all(12),
                  child: icon('ic_lock', c: onSecondary),
                ),
                suffixIcon: Padding(
                  padding: const .all(12),
                  child: GestureDetector(
                    onTap: () => setState(() => obscure = !obscure),
                    child: icon(
                      'ic_eye${obscure ? '_off' : ''}',
                      c: onSecondary,
                    ),
                  ),
                ),
                hintText: '비밀번호를 입력하세요',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
            const SizedBox(height: 25),
            GestureDetector(
              onTap: () async => await login(email.text, pass.text),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  color: primary,
                ),
                width: .maxFinite,
                height: 54,
                child: const Center(
                  child: Text(
                    '로그인',
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: .center,
              spacing: 5,
              children: [
                Text(
                  '계정이 없으신가요?',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
                GestureDetector(
                  onTap: () => push(SignUpScreen()),
                  child: const Text(
                    '회원가입',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: .bold,
                      color: primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> login(String email, String password) async {
    final ctrl = AppStateProvider.of(context);
    await ctrl.login({"email": email, "password": password});
  }
}
