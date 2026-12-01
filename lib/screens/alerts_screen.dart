import 'package:flutter/material.dart';

class AlertProductItem {
  final String id;
  final String dateText;
  final String title;
  final String quantityText;
  final String statusText;
  final Color dateBgColor;
  final Color dateTextColor;
  final int daysCategory; // 0 = Hoje, 1 = Amanhã, <=7 = 7 dias

  AlertProductItem({
    required this.id,
    required this.dateText,
    required this.title,
    required this.quantityText,
    required this.statusText,
    required this.dateBgColor,
    required this.dateTextColor,
    required this.daysCategory,
  });
}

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
  // Filter state: null = Todos, 'hoje', 'amanha', '7dias'
  String? _selectedFilter;

  final List<AlertProductItem> _alertProducts = [
    AlertProductItem(
      id: '1',
      dateText: '21/11',
      title: 'Queijo Mussarela Fatiado',
      quantityText: '6 un.',
      statusText: 'Vence hoje',
      dateBgColor: const Color(0xFFFFE2E2),
      dateTextColor: const Color(0xFF991B1B),
      daysCategory: 0,
    ),
    AlertProductItem(
      id: '2',
      dateText: '21/11',
      title: 'Presunto Cozido',
      quantityText: '8 un.',
      statusText: 'Vence hoje',
      dateBgColor: const Color(0xFFFFE2E2),
      dateTextColor: const Color(0xFF991B1B),
      daysCategory: 0,
    ),
    AlertProductItem(
      id: '3',
      dateText: '21/11',
      title: 'Pão de Leite 6un',
      quantityText: '12 un.',
      statusText: 'Vence hoje',
      dateBgColor: const Color(0xFFFFE2E2),
      dateTextColor: const Color(0xFF991B1B),
      daysCategory: 0,
    ),
    AlertProductItem(
      id: '4',
      dateText: '22/11',
      title: 'Iogurte Natural 170g',
      quantityText: '24 un.',
      statusText: 'Vence amanhã',
      dateBgColor: const Color(0xFFFFE2E2),
      dateTextColor: const Color(0xFF991B1B),
      daysCategory: 1,
    ),
    AlertProductItem(
      id: '5',
      dateText: '24/11',
      title: 'Pão de Forma Integral',
      quantityText: '10 un.',
      statusText: 'Em 3 dias',
      dateBgColor: const Color(0xFFFEF3C7),
      dateTextColor: const Color(0xFF92400E),
      daysCategory: 3,
    ),
    AlertProductItem(
      id: '6',
      dateText: '26/11',
      title: 'Ração Úmida Sachê 85g',
      quantityText: '30 un.',
      statusText: 'Em 5 dias',
      dateBgColor: const Color(0xFFFEF3C7),
      dateTextColor: const Color(0xFF92400E),
      daysCategory: 5,
    ),
    AlertProductItem(
      id: '7',
      dateText: '28/11',
      title: 'Leite Integral 1L',
      quantityText: '18 un.',
      statusText: 'Em 7 dias',
      dateBgColor: const Color(0xFFFEF3C7),
      dateTextColor: const Color(0xFF92400E),
      daysCategory: 7,
    ),
  ];

  List<AlertProductItem> get _filteredList {
    if (_selectedFilter == 'hoje') {
      return _alertProducts.where((item) => item.daysCategory == 0).toList();
    } else if (_selectedFilter == 'amanha') {
      return _alertProducts.where((item) => item.daysCategory == 1).toList();
    } else if (_selectedFilter == '7dias') {
      return _alertProducts.where((item) => item.daysCategory <= 7).toList();
    }
    return _alertProducts;
  }

  void _toggleFilter(String filterKey) {
    setState(() {
      if (_selectedFilter == filterKey) {
        _selectedFilter = null; // Limpa o filtro se clicar no mesmo card
      } else {
        _selectedFilter = filterKey;
      }
    });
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
                  const Expanded(
                    child: Text(
                      'Produtos perto do vencimento',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            // 3 Summary Metric Cards Row (Interactive Filters)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      filterKey: 'hoje',
                      value: '3',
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
                      value: '14',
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
              child: _filteredList.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.check_circle_outline, size: 48, color: Color(0xFF00B779)),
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
        return 'Vencendo Hoje (3)';
      case 'amanha':
        return 'Vencendo Amanhã (1)';
      case '7dias':
        return 'Próximos 7 Dias (14)';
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

  Widget _buildAlertTile(AlertProductItem item) {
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
          // Left Date Pill Container
          Container(
            width: 76,
            height: 44,
            decoration: BoxDecoration(
              color: item.dateBgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                item.dateText,
                style: TextStyle(
                  color: item.dateTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          // Title & Subtitle Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: darkTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.quantityText} · ${item.statusText}',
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
