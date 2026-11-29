import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/screens/detail_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class FavoriteScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    print('init');
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async => await getFavorites(),
    );
  }

  Future<void> getFavorites() async {
    final ctrl = AppStateProvider.of(context);
    await ctrl.getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = AppStateProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('관심상품', style: TextStyle(fontWeight: .bold)),
      ),
      body: Padding(
        padding: const .fromLTRB(14, 14, 14, 0),
        child: Column(
          children: [
            if (ctrl.favorites.isEmpty)
              Expanded(
                child: Center(
                  child: Column(
                    spacing: 6,
                    mainAxisAlignment: .center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: onPrimary,
                          shape: .circle,
                        ),
                        width: 85,
                        height: 85,
                        child: Center(
                          child: icon('ic_heart', c: primary, h: 35),
                        ),
                      ),
                      Text(
                        '관심상품이 없습니다.',
                        style: TextStyle(fontWeight: .bold, fontSize: 16),
                      ),
                      Text(
                        '마음에 드는 상품에 하트를 눌러 보세요.',
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final model = ctrl.favorites[index];
                    return GestureDetector(
                      onTap: () async {
                        final detailModel = await ctrl.getDetailById(model.id);
                        if (detailModel == null) {
                          showToast('일치하는 상품을 찾을 수 없습니다');
                          return;
                        }
                        push(
                          DetailScreen(
                            modelId: model.id,
                            detailModel: detailModel,
                          ),
                        );
                      },
                      child: Row(
                        spacing: 12,
                        children: [
                          Container(
                            clipBehavior: .hardEdge,
                            decoration: BoxDecoration(
                              borderRadius: .circular(12),
                            ),
                            width: 75,
                            height: 75,
                            child: imageNet(model.imageUrl),
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                model.name,
                                style: TextStyle(fontWeight: .bold),
                              ),
                              Text(
                                '${format(model.price)}원',
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: primary,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () async => await ctrl.removeFav(model),
                            child: icon(
                              'ic_heart${model.isFavorite ? '_filled' : ''}',
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, _) =>
                      Divider(color: Colors.grey.shade300),
                  itemCount: ctrl.favorites.length,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
