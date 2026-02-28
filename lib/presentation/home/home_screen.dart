import 'package:flutter/material.dart';
import 'package:flutter_assignment/presentation/home/model/product_item.dart';
import 'package:flutter_assignment/presentation/home/provider/product_provider.dart';
import 'package:flutter_assignment/presentation/home/widget/product_card.dart';
import 'package:flutter_assignment/utils/helper_funtion.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollCtrl = ScrollController();
  int _activeTab = 0;

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onTabTap(int i) {
    if (i == _activeTab) return;
    setState(() => _activeTab = i);
  }

  Future<void> _handleRefresh() async {
    // simulate fetch
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    context.read<ProductProvider>().fetchAll();
  }

  @override
  Widget build(BuildContext context) {
    final products = dummyData[tabLabels[_activeTab]] ?? [];

    return Scaffold(
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return RefreshIndicator(
            onRefresh: _handleRefresh,
            color: Colors.amber,
            child: CustomScrollView(
              controller: _scrollCtrl,
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  automaticallyImplyLeading: false,
                  expandedHeight: 160.0,
                  collapsedHeight: kToolbarHeight,
                  pinned: true,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  flexibleSpace: FlexibleSpaceBar(
                    titlePadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    title: SizedBox(
                      height: 35,
                      child: SearchBar(
                        hintText: 'Search products...',
                        leading: const Icon(Icons.search, size: 20),
                        backgroundColor: WidgetStateProperty.all(Colors.white),
                        elevation: WidgetStateProperty.all(1),
                        padding: WidgetStateProperty.all(
                          const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),
                    ),
                    background: Container(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            'https://static.vecteezy.com/system/resources/thumbnails/004/707/502/small/online-shopping-on-phone-buy-sell-business-digital-web-banner-application-money-advertising-payment-ecommerce-illustration-search-vector.jpg',
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // sticky tab bar — using SliverPersistentHeader so it pins
                // naturally with the sliver system, no hacks needed
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabBarDelegate(
                    activeIndex: _activeTab,
                    onTap: _onTabTap,
                    bgColor: Theme.of(context).scaffoldBackgroundColor,
                  ),
                ),

                // product grid wrapped in gesture detector for swipe support.
                // using Column here instead of a ListView because we already
                // have a scroll view above — nesting two scrollables would
                // cause gesture conflicts
                SliverToBoxAdapter(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onHorizontalDragEnd: (d) {
                      final v = d.primaryVelocity ?? 0;
                      if (v < -200 && _activeTab < tabLabels.length - 1) {
                        _onTabTap(_activeTab + 1);
                      } else if (v > 200 && _activeTab > 0) {
                        _onTabTap(_activeTab - 1);
                      }
                    },
                    child: _buildGrid(products),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGrid(List<ProductItem> items) {
    if (items.isEmpty) {
      return const SizedBox(
        height: 300,
        child: Center(child: Text('Nothing here yet')),
      );
    }

    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ProductCard(item: items[i])),
            const SizedBox(width: 10),
            i + 1 < items.length
                ? Expanded(child: ProductCard(item: items[i + 1]))
                : const Expanded(child: SizedBox()),
          ],
        ),
      );
      if (i + 2 < items.length) rows.add(const SizedBox(height: 10));
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(children: rows),
    );
  }
}

// keeping delegate simple — just holds the tab row and pins it
class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final int activeIndex;
  final ValueChanged<int> onTap;
  final Color bgColor;

  const _TabBarDelegate({
    required this.activeIndex,
    required this.onTap,
    required this.bgColor,
  });

  @override
  double get minExtent => 44;

  @override
  double get maxExtent => 44;

  @override
  bool shouldRebuild(_TabBarDelegate old) =>
      old.activeIndex != activeIndex || old.bgColor != bgColor;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(6),
          topRight: Radius.circular(6),
        ),
        boxShadow: overlapsContent
            ? [
                BoxShadow(
                  color: HelperFunction.colorWithOpacity(Colors.black, 0.8),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Row(
        children: List.generate(tabLabels.length, (i) {
          final isActive = i == activeIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
                decoration: BoxDecoration(
                  color: isActive ? Colors.amber : Colors.transparent,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
                child: Center(
                  child: Text(
                    tabLabels[i],
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 13,
                      color: isActive ? Colors.white : Colors.grey[600],
                      fontWeight: isActive
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
