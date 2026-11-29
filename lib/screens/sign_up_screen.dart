import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  final passCheck = TextEditingController();
  final name = TextEditingController();
  final p1 = TextEditingController();
  final p2 = TextEditingController();
  final p3 = TextEditingController();

  final node1 = FocusNode();
  final node2 = FocusNode();

  bool isAgree = false;
  bool obscure1 = true;
  bool obscure2 = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: Padding(
          padding: const .all(14),
          child: GestureDetector(onTap: () => pop(), child: icon('ic_back')),
        ),
        title: Text('회원가입', style: TextStyle(fontWeight: .bold)),
      ),
      body: Padding(
        padding: const .fromLTRB(16, 0, 16, 16),
        child: Column(
          spacing: 10,
          children: [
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
            TextField(
              controller: email,
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                hintText: 'email@example.com',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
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
            TextField(
              controller: pass,
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                suffixIcon: Padding(
                  padding: const .all(12),
                  child: GestureDetector(
                    onTap: () => setState(() => obscure1 = !obscure1),
                    child: icon(
                      'ic_eye${obscure1 ? '_off' : ''}',
                      c: onSecondary,
                    ),
                  ),
                ),
                hintText: '영문•숫자•특수문자 포함 8자 이상',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
            const Row(
              children: [
                Text(
                  '비밀번호 확인',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: title,
                  ),
                ),
              ],
            ),
            TextField(
              controller: passCheck,
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                suffixIcon: Padding(
                  padding: const .all(12),
                  child: GestureDetector(
                    onTap: () => setState(() => obscure2 = !obscure2),
                    child: icon(
                      'ic_eye${obscure2 ? '_off' : ''}',
                      c: onSecondary,
                    ),
                  ),
                ),
                hintText: '비밀번호를 한 번 더 입력하세요',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
            const Row(
              children: [
                Text(
                  '이름',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: title,
                  ),
                ),
              ],
            ),
            TextField(
              controller: name,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Zㄱ-ㅎㅏ-ㅣ가-힣]')),
              ],
              decoration: InputDecoration(
                fillColor: secondary,
                filled: true,
                hintText: '이름을 입력하세요',
                hintStyle: TextStyle(color: onSecondary),
                border: OutlineInputBorder(
                  borderRadius: .circular(12),
                  borderSide: .none,
                ),
              ),
            ),
            const Row(
              children: [
                Text(
                  '휴대폰 번호',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: title,
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: TextField(
                    controller: p1,
                    textAlign: .center,
                    maxLength: 3,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      if (value.length > 2) {
                        FocusScope.of(context).requestFocus(node1);
                      }
                    },
                    decoration: InputDecoration(
                      fillColor: secondary,
                      filled: true,
                      hintText: '010',
                      hintStyle: TextStyle(color: onSecondary),
                      counter: SizedBox(),
                      border: OutlineInputBorder(
                        borderRadius: .circular(12),
                        borderSide: .none,
                      ),
                    ),
                  ),
                ),
                const Text('-'),
                Expanded(
                  child: TextField(
                    controller: p2,
                    textAlign: .center,
                    focusNode: node1,
                    maxLength: 4,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      if (value.length > 3) {
                        FocusScope.of(context).requestFocus(node2);
                      }
                    },
                    decoration: InputDecoration(
                      fillColor: secondary,
                      filled: true,
                      hintText: '0000',
                      hintStyle: TextStyle(color: onSecondary),
                      counter: SizedBox(),
                      border: OutlineInputBorder(
                        borderRadius: .circular(12),
                        borderSide: .none,
                      ),
                    ),
                  ),
                ),
                const Text('-'),
                Expanded(
                  child: TextField(
                    controller: p3,
                    textAlign: .center,
                    focusNode: node2,
                    maxLength: 4,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      fillColor: secondary,
                      filled: true,
                      hintText: '0000',
                      hintStyle: TextStyle(color: onSecondary),
                      counter: SizedBox(),
                      border: OutlineInputBorder(
                        borderRadius: .circular(12),
                        borderSide: .none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Transform.scale(
                  scale: 1.2,
                  child: Checkbox(
                    activeColor: primary,
                    side: .new(color: onSecondary, width: 1.2),
                    value: isAgree,
                    onChanged: (value) => setState(() => isAgree = value!),
                  ),
                ),
                const Text('이용약관 동의 ', style: TextStyle(fontWeight: .bold)),
                Text(
                  '(필수)',
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
                const Spacer(),
                Text(
                  '보기',
                  style: TextStyle(
                    decoration: .underline,
                    fontWeight: .bold,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const Spacer(),
            GestureDetector(
              onTap: () async => isAgree
                  ? await signup(
                      email.text,
                      pass.text,
                      passCheck.text,
                      name.text,
                      p1.text,
                      p2.text,
                      p3.text,
                    )
                  : showToast('이용약관에 동의해주세요'),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: .circular(12),
                  color: primary,
                ),
                width: .maxFinite,
                height: 54,
                child: const Center(
                  child: Text(
                    '회원가입',
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> signup(
    String email,
    String password,
    String passwordConfirm,
    String name,
    String p1,
    String p2,
    String p3,
  ) async {
    final ctrl = AppStateProvider.of(context);
    await ctrl.signup({
      "email": email,
      "password": password,
      "passwordConfirm": passwordConfirm,
      "name": name,
      "phone": "$p1-$p2-$p3",
    });
  }
}
