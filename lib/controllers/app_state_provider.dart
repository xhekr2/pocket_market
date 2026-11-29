import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_controller.dart';

class AppStateProvider extends InheritedNotifier<AppController> {
  const new({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStateProvider>()!.notifier!;
}
