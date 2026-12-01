import 'package:flutter/material.dart';

class ProductItem {
  final String id;
  final String name;
  final String category;
  final String badgeText;
  final Color badgeBgColor;
  final Color badgeTextColor;
  final Color cardHeaderBgColor;
  final Color iconColor;
  final IconData icon;
  final String expirationDate;

  ProductItem({
    required this.id,
    required this.name,
    required this.category,
    required this.badgeText,
    required this.badgeBgColor,
    required this.badgeTextColor,
    required this.cardHeaderBgColor,
    required this.iconColor,
    required this.icon,
    required this.expirationDate,
  });
}

class InventoryScreen extends StatefulWidget {
  final String initialFilter;
  final VoidCallback? onBack;

  const InventoryScreen({
    super.key,
    this.initialFilter = 'Todos',
    this.onBack,
  });

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  late String _selectedCategory;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<String> _categories = [
    'Todos',
    'Laticínios',
    'Frios',
    'Padaria',
    'Açougue',
    'Hortifrúti',
  ];

  final List<ProductItem> _mockProducts = [
    ProductItem(
      id: '1',
      name: 'Queijo Mussarela Fatiado',
      category: 'Frios',
      badgeText: 'Vence hoje',
      badgeBgColor: const Color(0xFFFFE2E2),
      badgeTextColor: const Color(0xFF991B1B),
      cardHeaderBgColor: const Color(0xFFFEF3C7),
      iconColor: const Color(0xFFD97706),
      icon: Icons.local_drink_rounded,
      expirationDate: '21/11/2026',
    ),
    ProductItem(
      id: '2',
      name: 'Iogurte Natural 170g',
      category: 'Laticínios',
      badgeText: 'Vence amanhã',
      badgeBgColor: const Color(0xFFFFE2E2),
      badgeTextColor: const Color(0xFF991B1B),
      cardHeaderBgColor: const Color(0xFFE0F2FE),
      iconColor: const Color(0xFF0284C7),
      icon: Icons.local_drink_rounded,
      expirationDate: '22/11/2026',
    ),
    ProductItem(
      id: '3',
      name: 'Leite Integral 1L (Lote 402)',
      category: 'Laticínios',
      badgeText: 'Em 3 dias',
      badgeBgColor: const Color(0xFFFEF3C7),
      badgeTextColor: const Color(0xFF92400E),
      cardHeaderBgColor: const Color(0xFFFFF7ED),
      iconColor: const Color(0xFFEA580C),
      icon: Icons.local_drink_rounded,
      expirationDate: '24/11/2026',
    ),
    ProductItem(
      id: '4',
      name: 'Presunto Cozido 500g',
      category: 'Frios',
      badgeText: 'Em 5 dias',
      badgeBgColor: const Color(0xFFFEF3C7),
      badgeTextColor: const Color(0xFF92400E),
      cardHeaderBgColor: const Color(0xFFF3E8FF),
      iconColor: const Color(0xFF9333EA),
      icon: Icons.restaurant_rounded,
      expirationDate: '26/11/2026',
    ),
    ProductItem(
      id: '5',
      name: 'Pão de Forma Tradicional 400g',
      category: 'Padaria',
      badgeText: 'Em 7 dias',
      badgeBgColor: const Color(0xFFECFDF5),
      badgeTextColor: const Color(0xFF065F46),
      cardHeaderBgColor: const Color(0xFFECFDF5),
      iconColor: const Color(0xFF059669),
      icon: Icons.bakery_dining_rounded,
      expirationDate: '28/11/2026',
    ),
    ProductItem(
      id: '6',
      name: 'Peito de Frango Resfriado 1kg',
      category: 'Açougue',
      badgeText: 'Em 12 dias',
      badgeBgColor: const Color(0xFFECFDF5),
      badgeTextColor: const Color(0xFF065F46),
      cardHeaderBgColor: const Color(0xFFF1F5F9),
      iconColor: const Color(0xFF475569),
      icon: Icons.set_meal_rounded,
      expirationDate: '03/12/2026',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialFilter;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProductItem> get _filteredProducts {
    return _mockProducts.where((product) {
      final matchesCategory = _selectedCategory == 'Todos' || product.category == _selectedCategory;
      final matchesQuery = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.category.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    const darkTextColor = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top App Bar Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: widget.onBack ?? () {},
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: darkTextColor,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Produto Cadastrado',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                ],
              ),
            ),

            // Search Bar Input
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: const InputDecoration(
                    hintText: 'Buscar produto',
                    hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 15),
                    prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF94A3B8), size: 22),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Horizontal Category Pills Filter
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isSelected = _selectedCategory == cat;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF0F172A) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: isSelected
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.03),
                                    blurRadius: 6,
                                  ),
                                ],
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            color: isSelected ? Colors.white : const Color(0xFF475569),
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Product Cards List
            Expanded(
              child: _filteredProducts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.inbox_outlined, size: 48, color: Color(0xFF94A3B8)),
                          SizedBox(height: 12),
                          Text(
                            'Nenhum produto encontrado',
                            style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
                      itemCount: _filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = _filteredProducts[index];
                        return _buildProductCard(product);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(ProductItem product) {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Box (Image Container + Badge)
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              color: product.cardHeaderBgColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Stack(
              children: [
                // Center Icon
                Center(
                  child: Icon(
                    product.icon,
                    size: 64,
                    color: product.iconColor,
                  ),
                ),

                // Expiration Badge (Top Right)
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: product.badgeBgColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.badgeText,
                      style: TextStyle(
                        color: product.badgeTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom Content Details
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Category Chip
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        product.category,
                        style: const TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // Expiration Date Text
                    Text(
                      'Validade: ${product.expirationDate}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
