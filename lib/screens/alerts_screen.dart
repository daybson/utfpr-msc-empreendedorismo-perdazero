import 'package:flutter/material.dart';
import '../models/product_lot.dart';
import '../services/product_repository.dart';

class AlertsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const AlertsScreen({
    super.key,
    this.onBack,
  });

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String? _selectedFilter;
  bool _isLoading = true;
  List<ProductLot> _alertProducts = [];

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    setState(() => _isLoading = true);
    final loaded = await ProductRepository.instance.loadLots();
    setState(() {
      _alertProducts = loaded.where((p) => p.status != 'Vendido' && p.status != 'Descartado').toList();
      _isLoading = false;
    });
  }

  List<ProductLot> get _filteredList {
    if (_selectedFilter == 'hoje') {
      return _alertProducts.where((item) => item.status == 'Crítico').toList();
    } else if (_selectedFilter == 'amanha') {
      return _alertProducts.where((item) => item.status == 'Crítico').toList();
    } else if (_selectedFilter == '7dias') {
      return _alertProducts.where((item) => item.status == 'Crítico' || item.status == 'Atenção').toList();
    }
    return _alertProducts;
  }

  void _toggleFilter(String filterKey) {
    setState(() {
      if (_selectedFilter == filterKey) {
        _selectedFilter = null;
      } else {
        _selectedFilter = filterKey;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const darkTextColor = Color(0xFF1E293B);
    const primaryGreen = Color(0xFF00B779);

    final hojeCount = _alertProducts.where((p) => p.status == 'Crítico').length;
    final atencaoCount = _alertProducts.where((p) => p.status == 'Atenção').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Produtos Vencendo', style: TextStyle(fontWeight: FontWeight.bold, color: darkTextColor)),
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(Icons.chevron_left_rounded, color: darkTextColor, size: 28),
                onPressed: widget.onBack,
              )
            : null,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // 3 Summary Metric Cards Row (Interactive Filters)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      filterKey: 'hoje',
                      value: '$hojeCount',
                      label: 'Hoje',
                      bgColor: const Color(0xFFFFE2E2),
                      textColor: const Color(0xFF991B1B),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard(
                      filterKey: 'amanha',
                      value: '1',
                      label: 'Amanhã',
                      bgColor: const Color(0xFFFFE2E2),
                      textColor: const Color(0xFF991B1B),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard(
                      filterKey: '7dias',
                      value: '${hojeCount + atencaoCount}',
                      label: '7 dias',
                      bgColor: const Color(0xFFFEF3C7),
                      textColor: const Color(0xFF92400E),
                    ),
                  ),
                ],
              ),
            ),

            if (_selectedFilter != null) ...[
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filtro ativo: ${_getFilterLabel()}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _selectedFilter = null),
                      child: const Text('Limpar filtro', style: TextStyle(fontSize: 13)),
                    ),
                  ],
                ),
              ),
            ] else
              const SizedBox(height: 20),

            // Product Alert Items List
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: primaryGreen))
                  : _filteredList.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.check_circle_outline, size: 48, color: primaryGreen),
                              SizedBox(height: 12),
                              Text(
                                'Nenhum produto nesta categoria de vencimento',
                                style: TextStyle(color: Color(0xFF64748B), fontSize: 15),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
                          itemCount: _filteredList.length,
                          itemBuilder: (context, index) {
                            final item = _filteredList[index];
                            return _buildAlertTile(item);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  String _getFilterLabel() {
    switch (_selectedFilter) {
      case 'hoje':
        return 'Vencendo Hoje';
      case 'amanha':
        return 'Vencendo Amanhã';
      case '7dias':
        return 'Próximos 7 Dias';
      default:
        return 'Todos';
    }
  }

  Widget _buildMetricCard({
    required String filterKey,
    required String value,
    required String label,
    required Color bgColor,
    required Color textColor,
  }) {
    final isSelected = _selectedFilter == filterKey;

    return InkWell(
      onTap: () => _toggleFilter(filterKey),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? textColor : Colors.transparent,
            width: isSelected ? 2.5 : 0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: textColor.withValues(alpha: 0.25),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                    height: 1.1,
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: textColor,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertTile(ProductLot item) {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Date Container with Auto Horizontal Padding to Prevent Text Wrap!
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: item.statusBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              item.expirationDateText,
              style: TextStyle(
                color: item.statusTextColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              softWrap: false,
              overflow: TextOverflow.visible,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.quantity} un. · Status: ${item.status}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF94A3B8),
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
