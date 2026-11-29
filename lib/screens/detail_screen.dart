import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/models/detail_model.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class DetailScreen extends StatefulWidget {
  final int modelId;
  final DetailModel detailModel;

  const new({super.key, required this.detailModel, required this.modelId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  DetailModel get model => widget.detailModel;

  @override
  Widget build(BuildContext context) {
    final ctrl = AppStateProvider.of(context);
    final index = ctrl.products.indexWhere(
      (element) => element.id == widget.modelId,
    );
    if (index == -1) {
      showToast('일치하는 상품을 찾을 수 없습니다');
      pop();
    }
    final productModel = ctrl.products[index];
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                SizedBox(
                  width: .maxFinite,
                  height: 350,
                  child: Stack(
                    children: [
                      imageNet(
                        widget.detailModel.imageUrl,
                        w: .maxFinite,
                        h: 350,
                        f: .cover,
                      ),
                      Container(
                        padding: const .symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: .topCenter,
                            end: .bottomCenter,
                            colors: [Colors.black38, Colors.transparent],
                          ),
                        ),
                        height: 90,
                        child: Row(
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => pop(),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(240),
                                  shape: .circle,
                                ),
                                width: 40,
                                height: 40,
                                child: Center(child: icon('ic_back')),
                              ),
                            ),
                            GestureDetector(
                              onTap: () async =>
                                  await ctrl.toggleFav(productModel),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(240),
                                  shape: .circle,
                                ),
                                width: 40,
                                height: 40,
                                child: Center(
                                  child: icon(
                                    'ic_heart${productModel.isFavorite ? '_filled' : ''}',
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const .fromLTRB(14, 12, 14, 0),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        model.name,
                        style: TextStyle(fontSize: 22, fontWeight: .bold),
                      ),
                      Text(
                        '${format(model.price)}원',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: .bold,
                          color: primary,
                        ),
                      ),
                      SizedBox(height: 6),
                      Row(
                        spacing: 8,
                        children: [
                          Container(
                            padding: const .symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: .circular(20),
                              color: secondary,
                            ),
                            child: Center(
                              child: Text(
                                model.category,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding: const .symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: .circular(20),
                              color: secondary,
                            ),
                            child: Center(
                              child: Text(
                                '${model.condition}등급',
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ),
                          Container(
                            padding: const .symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: .circular(20),
                              color: secondary,
                            ),
                            child: Center(
                              child: Text(
                                model.tradeTypeLabel,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Divider(height: 20, color: Colors.grey.shade300),
                      Row(
                        spacing: 12,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: .circle,
                              color: onPrimary,
                            ),
                            width: 45,
                            height: 45,
                            child: Center(
                              child: Text(
                                model.seller['name'][0],
                                style: TextStyle(
                                  color: primary,
                                  fontWeight: .bold,
                                ),
                              ),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text(
                                model.seller['name'],
                                style: TextStyle(fontWeight: .bold),
                              ),
                              Text(
                                model.seller['email'],
                                style: TextStyle(
                                  color: Colors.grey.shade700,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Divider(height: 20, color: Colors.grey.shade300),
                      Text('상태 설명', style: TextStyle(fontWeight: .bold)),
                      SizedBox(height: 6),
                      Row(
                        spacing: 8,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: primary,
                              borderRadius: .circular(6),
                            ),
                            width: 22,
                            height: 22,
                            child: Center(
                              child: Text(
                                model.condition,
                                style: TextStyle(
                                  fontWeight: .bold,
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            model.conditionLabel,
                            style: TextStyle(fontWeight: .bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text('상품 설명', style: TextStyle(fontWeight: .bold)),
                      SizedBox(height: 4),
                      Text(
                        model.description,
                        style: TextStyle(
                          fontWeight: .bold,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const .symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              border: .fromLTRB(top: .new(color: Colors.grey.shade400)),
            ),
            width: .maxFinite,
            height: 74,
            child: GestureDetector(
              onTap: () => showToast('채팅 기능은 준비중입니다'),
              child: Container(
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: .circular(12),
                ),
                width: .maxFinite,
                height: 54,
                child: Row(
                  mainAxisAlignment: .center,
                  spacing: 4,
                  children: [
                    icon('ic_chat', c: Colors.white, h: 18),
                    Text(
                      '채팅하기',
                      style: TextStyle(fontWeight: .bold, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
