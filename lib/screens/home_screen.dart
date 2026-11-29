import 'package:material_ui/material_ui.dart';
import 'package:pocket_market_module_a_refactor/common.dart';
import 'package:pocket_market_module_a_refactor/controllers/app_state_provider.dart';
import 'package:pocket_market_module_a_refactor/screens/detail_screen.dart';
import 'package:pocket_market_module_a_refactor/store.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final search = TextEditingController();
  final scroll = ScrollController();
  final menu = MenuController();
  final categories = ["전체", "디지털기기", "도서", "의류", "가구", "스포츠", "음반", "게임", "기타"];
  final sorts = [
    {"code": "latest", "label": "최신 등록순"},
    {"code": "popular", "label": "인기순"},
    {"code": "price_asc", "label": "낮은 가격순"},
    {"code": "price_desc", "label": "높은 가격순"},
  ];
  int selectSort = 0;
  Set selectCategories = {};

  @override
  Widget build(BuildContext context) {
    final ctrl = AppStateProvider.of(context);
    return RefreshIndicator(
      color: primary,
      backgroundColor: bgColor,
      onRefresh: () async {
        selectSort = 0;
        selectCategories.clear();
        search.clear();
        await ctrl.refresh();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            spacing: 8,
            children: [
              Image.asset('assets/app_icon.png', height: 35),
              const Text('Pocket Market', style: TextStyle(fontWeight: .bold)),
            ],
          ),
          actionsPadding: const .only(right: 12),
          actions: [
            GestureDetector(
              onTap: () => showDialog(
                context: context,
                builder: (context) => StatefulBuilder(
                  builder: (context, update) => AlertDialog(),
                ),
              ),
              child: icon('ic_barcode'),
            ),
            SizedBox(width: 8),
            icon('ic_bell'),
          ],
        ),
        body: Padding(
          padding: const .symmetric(horizontal: 16),
          child: Column(
            spacing: 8,
            children: [
              TextField(
                controller: search,
                onSubmitted: (_) async => await ctrl.setQuery(search.text),
                decoration: InputDecoration(
                  fillColor: secondary,
                  filled: true,
                  hintStyle: TextStyle(color: onSecondary),
                  hintText: '상품명을 검색하세요',
                  prefixIcon: Padding(
                    padding: const .all(12),
                    child: icon('ic_search', c: onSecondary),
                  ),
                  border: OutlineInputBorder(
                    borderSide: .none,
                    borderRadius: .circular(30),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
                child: ListView.separated(
                  scrollDirection: .horizontal,
                  itemBuilder: (context, index) =>
                      categoryChip(categories[index], index),
                  separatorBuilder: (_, _) => SizedBox(width: 8),
                  itemCount: categories.length,
                ),
              ),
              Row(
                children: [
                  Text(
                    '총 ',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
                  ),
                  Text(
                    '${ctrl.products.length}',
                    style: TextStyle(fontWeight: .bold, fontSize: 12),
                  ),
                  Text(
                    '개',
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
                  ),
                  const Spacer(),
                  MenuAnchor(
                    controller: menu,
                    style: MenuStyle(backgroundColor: .all(bgColor)),
                    menuChildren: .generate(
                      sorts.length,
                      (index) => MenuItemButton(
                        style: ButtonStyle(minimumSize: .all(Size(120, 40))),
                        child: Text(
                          sorts[index]['label']!,
                          style: TextStyle(color: Colors.black),
                        ),
                        onPressed: () async {
                          selectSort = index;
                          await ctrl.setSort(sorts[selectSort]['code']!);
                        },
                      ),
                    ),
                    child: GestureDetector(
                      onTap: () => menu.open(),
                      child: Row(
                        children: [
                          Text(
                            sorts[selectSort]['label']!,
                            style: TextStyle(fontSize: 12, fontWeight: .bold),
                          ),
                          Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: GridView.builder(
                  controller: scroll,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    mainAxisExtent: 220,
                  ),
                  itemBuilder: (context, index) {
                    final model = ctrl.products[index];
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
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Expanded(
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: Container(
                                    clipBehavior: .hardEdge,
                                    decoration: BoxDecoration(
                                      borderRadius: .circular(12),
                                    ),
                                    child: imageNet(
                                      model.imageUrl,
                                      f: .cover,
                                      w: .maxFinite,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 10,
                                  right: 10,
                                  child: GestureDetector(
                                    onTap: () async =>
                                        await ctrl.toggleFav(model),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: .circle,
                                        color: Colors.white,
                                      ),
                                      width: 35,
                                      height: 35,
                                      child: Center(
                                        child: icon(
                                          'ic_heart${model.isFavorite ? '_filled' : ''}',
                                          h: 22,
                                          c: model.isFavorite
                                              ? error1
                                              : Colors.grey.shade600,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(model.name, style: TextStyle(fontWeight: .bold)),
                          Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Text(
                                '${format(model.price)}원',
                                style: TextStyle(
                                  fontWeight: .bold,
                                  color: primary,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: onPrimary,
                                  borderRadius: .circular(6),
                                ),
                                width: 20,
                                height: 20,
                                child: Center(
                                  child: Text(
                                    model.condition,
                                    style: TextStyle(
                                      fontWeight: .bold,
                                      fontSize: 12,
                                      color: primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  itemCount: ctrl.products.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget categoryChip(String l, int i) {
    final ctrl = AppStateProvider.of(context);
    final isAll = i == 0;
    final isSelected = isAll
        ? selectCategories.isEmpty
        : selectCategories.contains(l);
    return GestureDetector(
      onTap: () async {
        isAll ? selectCategories.clear() : selectCategories.add(l);
        await ctrl.setCategory(selectCategories.join(','));
      },
      child: Container(
        padding: const .symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: .circular(20),
          color: isSelected
              ? primary
              : isAll
              ? Colors.grey.shade500
              : secondary,
        ),
        child: Center(
          child: Text(
            l,
            style: TextStyle(
              fontWeight: .bold,
              fontSize: 12,
              color: isSelected ? bgColor : Colors.grey.shade700,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> getProduct() async {
    final ctrl = AppStateProvider.of(context);
    await ctrl.getProduct();
  }

  Future<void> getProductMore() async {
    final ctrl = AppStateProvider.of(context);
    if (ctrl.isLoading) return;
    await ctrl.getProductMore();
  }

  @override
  void initState() {
    super.initState();
    scroll.addListener(() async {
      if (scroll.offset >= scroll.position.maxScrollExtent &&
          scroll.position.maxScrollExtent > 0) {
        await getProductMore();
      }
    });
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async => await getProduct(),
    );
  }
}
