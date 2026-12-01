import 'package:flutter/material.dart';

class MobileLotItem {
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
  final double unitPrice;
  final int quantity;
  bool isSelected;

  MobileLotItem({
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
    required this.unitPrice,
    required this.quantity,
    this.isSelected = false,
  });

  double get totalValue => unitPrice * quantity;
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
  late String _selectedStatusFilter;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<String> _statusFilters = [
    'Todos',
    'Críticos',
    'Atenção',
    'Em dia',
  ];

  late List<MobileLotItem> _mockProducts;

  @override
  void initState() {
    super.initState();
    _selectedStatusFilter = widget.initialFilter;

    _mockProducts = [
      MobileLotItem(
        id: '1',
        name: 'Queijo Mussarela Fatiado',
        category: 'Frios',
        badgeText: 'Crítico',
        badgeBgColor: const Color(0xFFFFE2E2),
        badgeTextColor: const Color(0xFF991B1B),
        cardHeaderBgColor: const Color(0xFFFEF3C7),
        iconColor: const Color(0xFFD97706),
        icon: Icons.local_drink_rounded,
        expirationDate: '21/11/2026',
        unitPrice: 9.00,
        quantity: 6,
        isSelected: false,
      ),
      MobileLotItem(
        id: '2',
        name: 'Presunto Cozido',
        category: 'Frios',
        badgeText: 'Crítico',
        badgeBgColor: const Color(0xFFFFE2E2),
        badgeTextColor: const Color(0xFF991B1B),
        cardHeaderBgColor: const Color(0xFFFEF3C7),
        iconColor: const Color(0xFFD97706),
        icon: Icons.restaurant_rounded,
        expirationDate: '21/11/2026',
        unitPrice: 6.00,
        quantity: 8,
        isSelected: true, // Selected in image
      ),
      MobileLotItem(
        id: '3',
        name: 'Iogurte Natural 170g',
        category: 'Laticínios',
        badgeText: 'Crítico',
        badgeBgColor: const Color(0xFFFFE2E2),
        badgeTextColor: const Color(0xFF991B1B),
        cardHeaderBgColor: const Color(0xFFE0F2FE),
        iconColor: const Color(0xFF0284C7),
        icon: Icons.local_drink_rounded,
        expirationDate: '22/11/2026',
        unitPrice: 4.00,
        quantity: 24,
        isSelected: true, // Selected in image
      ),
      MobileLotItem(
        id: '4',
        name: 'Pão de Forma Integral',
        category: 'Padaria',
        badgeText: 'Atenção',
        badgeBgColor: const Color(0xFFFEF3C7),
        badgeTextColor: const Color(0xFF92400E),
        cardHeaderBgColor: const Color(0xFFFFF7ED),
        iconColor: const Color(0xFFEA580C),
        icon: Icons.bakery_dining_rounded,
        expirationDate: '24/11/2026',
        unitPrice: 7.00,
        quantity: 10,
        isSelected: false,
      ),
      MobileLotItem(
        id: '5',
        name: 'Ração Úmida Sachê 85g',
        category: 'Pet',
        badgeText: 'Atenção',
        badgeBgColor: const Color(0xFFFEF3C7),
        badgeTextColor: const Color(0xFF92400E),
        cardHeaderBgColor: const Color(0xFFF3E8FF),
        iconColor: const Color(0xFF9333EA),
        icon: Icons.pets_rounded,
        expirationDate: '26/11/2026',
        unitPrice: 3.00,
        quantity: 30,
        isSelected: false,
      ),
      MobileLotItem(
        id: '6',
        name: 'Requeijão Cremoso 200g',
        category: 'Laticínios',
        badgeText: 'Em dia',
        badgeBgColor: const Color(0xFFDCFCE7),
        badgeTextColor: const Color(0xFF166534),
        cardHeaderBgColor: const Color(0xFFDCFCE7),
        iconColor: const Color(0xFF166534),
        icon: Icons.set_meal_rounded,
        expirationDate: '03/12/2026',
        unitPrice: 7.00,
        quantity: 15,
        isSelected: false,
      ),
      MobileLotItem(
        id: '7',
        name: 'Petisco Dental Cães',
        category: 'Pet',
        badgeText: 'Em dia',
        badgeBgColor: const Color(0xFFDCFCE7),
        badgeTextColor: const Color(0xFF166534),
        cardHeaderBgColor: const Color(0xFFF1F5F9),
        iconColor: const Color(0xFF475569),
        icon: Icons.pets_rounded,
        expirationDate: '05/01/2027',
        unitPrice: 10.00,
        quantity: 20,
        isSelected: false,
      ),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MobileLotItem> get _filteredProducts {
    return _mockProducts.where((product) {
      final matchesStatus = _selectedStatusFilter == 'Todos' || product.badgeText == _selectedStatusFilter;
      final matchesQuery = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.category.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesStatus && matchesQuery;
    }).toList();
  }

  List<MobileLotItem> get _selectedLots => _mockProducts.where((p) => p.isSelected).toList();

  double get _selectedTotalValue => _selectedLots.fold(0, (sum, p) => sum + p.totalValue);

  void _markSelectedAsSold() {
    final count = _selectedLots.length;
    if (count == 0) return;

    setState(() {
      for (var lot in _selectedLots) {
        lot.isSelected = false;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count lote(s) marcado(s) como vendido(s)!'),
        backgroundColor: const Color(0xFF00B779),
      ),
    );
  }

  void _createPromotionForSelected() {
    final count = _selectedLots.length;
    if (count == 0) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Promoção aplicada para $count lote(s)!'),
        backgroundColor: const Color(0xFFF59E0B),
      ),
    );
  }

  void _discardSelected() {
    final count = _selectedLots.length;
    if (count == 0) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$count lote(s) descartado(s)!'),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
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
                    'Estoque e Validades',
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
                    hintText: 'Buscar produto, categoria ou código...',
                    hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                    prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF94A3B8), size: 22),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Horizontal Status Pills Filter
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                itemCount: _statusFilters.length,
                itemBuilder: (context, index) {
                  final status = _statusFilters[index];
                  final isSelected = _selectedStatusFilter == status;

                  return Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedStatusFilter = status;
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
                          status,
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

            // Dark Action Banner when Items are Selected
            if (_selectedLots.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${_selectedLots.length} lote(s) selecionado(s)',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'R\$ ${_selectedTotalValue.toStringAsFixed(2).replaceAll('.', ',')}',
                            style: const TextStyle(
                              color: primaryGreen,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _createPromotionForSelected,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF59E0B),
                                foregroundColor: Colors.black,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Promoção', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _markSelectedAsSold,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryGreen,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Vendido', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _discardSelected,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFEF4444),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Descartar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 8),

            // Product Cards List with Checkboxes for Batch Selection
            Expanded(
              child: _filteredProducts.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.inbox_outlined, size: 48, color: Color(0xFF94A3B8)),
                          SizedBox(height: 12),
                          Text(
                            'Nenhum lote encontrado',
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

  Widget _buildProductCard(MobileLotItem product) {
    const primaryGreen = Color(0xFF00B779);
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: product.isSelected ? const Color(0xFFF0FDF4) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: product.isSelected ? primaryGreen : Colors.transparent,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Row (Checkbox + Title + Status Badge)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Checkbox(
                  value: product.isSelected,
                  activeColor: primaryGreen,
                  onChanged: (val) {
                    setState(() {
                      product.isSelected = val == true;
                    });
                  },
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: darkTextColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${product.category} · ${product.quantity} un. em estoque',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: product.badgeBgColor,
                    borderRadius: BorderRadius.circular(16),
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
              ],
            ),
          ),

          const Divider(height: 1, color: Color(0xFFF1F5F9)),

          // Bottom Info Row (Validity + Value)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.event_outlined, size: 16, color: Color(0xFF64748B)),
                    const SizedBox(width: 6),
                    Text(
                      'Validade: ${product.expirationDate}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                  ],
                ),
                Text(
                  'R\$ ${product.totalValue.toStringAsFixed(2).replaceAll('.', ',')}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
