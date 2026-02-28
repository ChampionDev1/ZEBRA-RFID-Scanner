import 'package:flutter/material.dart';
import 'package:scalex_rfid_scanner/core/theme/app_colors.dart';
import 'package:scalex_rfid_scanner/core/constants/app_strings.dart';
import 'package:scalex_rfid_scanner/shared/models/locate_product_model.dart';
import 'package:scalex_rfid_scanner/shared/widgets/app_product_item.dart';
import 'package:scalex_rfid_scanner/features/home/locate/presentation/locate_rfid_item_widget.dart';

class LocatePage extends StatefulWidget {
  const LocatePage({super.key});

  @override
  State<LocatePage> createState() => _LocatePageState();
}

class _LocatePageState extends State<LocatePage> {
  final TextEditingController _searchController = TextEditingController();
  List<LocateProductModel> _filteredProducts = [];
  
  // Selected product state
  LocateProductModel? _selectedProduct;
  
  final List<LocateProductModel> _allProducts = [
    LocateProductModel(
      title: 'Summer Dream',
      sku: 'SKU: 234567984',
      rfidSn: '000323456789ABCDE2',
    ),
    LocateProductModel(
      title: 'Celestial Crown',
      sku: 'SKU: 234567984',
      rfidSn: '000323456789ABCDE2',
    ),
    LocateProductModel(
      title: 'Memories, Moments',
      sku: 'SKU: 234567984',
      rfidSn: '000323456789ABCDE2',
    ),
    LocateProductModel(
      title: 'Eternal Spark',
      sku: 'SKU: 234567984',
      rfidSn: '000323456789ABCDE2',
    ),
    LocateProductModel(
      title: 'Infinity Cluster',
      sku: 'SKU: 234567984',
      rfidSn: '000323456789ABCDE2',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredProducts = _allProducts;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      final query = _searchController.text.toLowerCase();
      if (query.isEmpty) {
        _filteredProducts = _allProducts;
      } else {
        _filteredProducts = _allProducts
            .where((product) => product.title.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _selectProduct(LocateProductModel product) {
    setState(() {
      _selectedProduct = product;
    });
  }

  void _goBack() {
    setState(() {
      _selectedProduct = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      transitionBuilder: (Widget child, Animation<double> animation) {
        // Determine if this is the incoming or outgoing widget
        final isDetailView = (child.key as ValueKey).value == 'product_detail';
        
        // Outgoing: slide left (negative), Incoming: slide from right (positive)
        final offsetAnimation = Tween<Offset>(
          begin: const Offset(1.0, 0.0), // Always come from right
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOut,
        ));
        
        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
        return Stack(
          alignment: Alignment.topLeft,
          children: <Widget>[
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      child: _selectedProduct != null
          ? _buildProductDetailView()
          : _buildProductListView(),
    );
  }

  Widget _buildProductListView() {
    return Padding(
      key: const ValueKey('product_list'),
      padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            LocateStrings.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.mainWhite,
            ),
          ),
          // Subheader
          const Text(
            LocateStrings.subtitle,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.secondaryGrey,
            ),
          ),
          const SizedBox(height: 24),
          // Choose product label
          const Text(
            LocateStrings.chooseProduct,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.mainWhite,
            ),
          ),
          const SizedBox(height: 12),
          // Search box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.transparentGrey,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search,
                  color: AppColors.mainPlaceholder,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.mainWhite,
                    ),
                    decoration: const InputDecoration(
                      hintText: LocateStrings.searchHint,
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: AppColors.mainPlaceholder,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List container
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: _filteredProducts.length,
              itemBuilder: (context, index) {
                final product = _filteredProducts[index];
                return AppProductItem(
                  product: product,
                  onTap: () => _selectProduct(product),
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 8);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductDetailView() {
    final rfidSNs = [
      '000123456789ABCDEF',
      '000123456789ABCDE0',
      '000123456789ABCDE1',
      '000123456789ABCDE2',
      '000123456789ABCDE3',
    ];

    return Padding(
      key: const ValueKey('product_detail'),
      padding: const EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back button
          GestureDetector(
            onTap: _goBack,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  Icons.arrow_back_ios,
                  size: 14,
                  color: AppColors.mainWhite,
                ),
                Text(
                  'Back',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.mainWhite,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Selected product widget
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
            decoration: BoxDecoration(
              color: AppColors.transparentGrey,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Row(
              children: [
                // Left rectangle
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.transparentGrey,
                    borderRadius: BorderRadius.circular(10.0),
                    image: const DecorationImage(
                      image: AssetImage('assets/logo.svg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // Text content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedProduct!.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.mainWhite,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        _selectedProduct!.sku,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.secondaryGreyMiddle,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        _selectedProduct!.rfidSn,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.secondaryGreyMiddle,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Pick Exact Product label
          const Text(
            LocateStrings.pickExactProduct,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.mainWhite,
            ),
          ),
          const SizedBox(height: 16),
          // Search box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: AppColors.transparentGrey,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.search,
                  color: AppColors.mainPlaceholder,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.mainWhite,
                    ),
                    decoration: InputDecoration(
                      hintText: LocateStrings.searchRFIDHint,
                      hintStyle: TextStyle(
                        fontSize: 16,
                        color: AppColors.mainPlaceholder,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List container
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: rfidSNs.length,
              itemBuilder: (context, index) {
                return LocateRfidItemWidget(
                  rfidSN: rfidSNs[index],
                  title: _selectedProduct!.title,
                  SKU: _selectedProduct!.sku,
                  onLocateTap: () {
                    // TODO: Navigate to locate process page
                  },
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 8);
              },
            ),
          ),
        ],
      ),
    );
  }
}
