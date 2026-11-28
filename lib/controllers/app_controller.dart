import 'package:material_ui/material_ui.dart';

class AppController extends ChangeNotifier {}

class AppStateProvider extends InheritedNotifier<AppController> {
  const new({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  AppController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppStateProvider>()!.notifier!;
}
