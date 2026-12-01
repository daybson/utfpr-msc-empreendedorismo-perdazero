import 'package:flutter/material.dart';

class WebInventoryLotItem {
  final String id;
  final String product;
  final String category;
  final int quantity;
  final String expirationDate;
  final String status;
  final Color statusBg;
  final Color statusColor;
  final double valueAmount;
  bool isSelected;

  WebInventoryLotItem({
    required this.id,
    required this.product,
    required this.category,
    required this.quantity,
    required this.expirationDate,
    required this.status,
    required this.statusBg,
    required this.statusColor,
    required this.valueAmount,
    this.isSelected = false,
  });

  String get formattedValue => 'R\$ ${valueAmount.toStringAsFixed(2).replaceAll('.', ',')}';
}

class WebInventoryScreen extends StatefulWidget {
  final VoidCallback? onNewLot;

  const WebInventoryScreen({
    super.key,
    this.onNewLot,
  });

  @override
  State<WebInventoryScreen> createState() => _WebInventoryScreenState();
}

class _WebInventoryScreenState extends State<WebInventoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _statusFilter = 'Todos';

  late List<WebInventoryLotItem> _lots;

  @override
  void initState() {
    super.initState();
    _lots = [
      WebInventoryLotItem(
        id: '1',
        product: 'Queijo Mussarela Fatiado',
        category: 'Frios',
        quantity: 6,
        expirationDate: '21/11/2026',
        status: 'Crítico',
        statusBg: const Color(0xFFFFE2E2),
        statusColor: const Color(0xFF991B1B),
        valueAmount: 54.00,
        isSelected: false,
      ),
      WebInventoryLotItem(
        id: '2',
        product: 'Presunto Cozido',
        category: 'Frios',
        quantity: 8,
        expirationDate: '21/11/2026',
        status: 'Crítico',
        statusBg: const Color(0xFFFFE2E2),
        statusColor: const Color(0xFF991B1B),
        valueAmount: 48.00,
        isSelected: true, // Selected in image
      ),
      WebInventoryLotItem(
        id: '3',
        product: 'Pão de Leite 6un',
        category: 'Padaria',
        quantity: 12,
        expirationDate: '21/11/2026',
        status: 'Crítico',
        statusBg: const Color(0xFFFFE2E2),
        statusColor: const Color(0xFF991B1B),
        valueAmount: 36.00,
        isSelected: false,
      ),
      WebInventoryLotItem(
        id: '4',
        product: 'Iogurte Natural 170g',
        category: 'Laticínios',
        quantity: 24,
        expirationDate: '22/11/2026',
        status: 'Crítico',
        statusBg: const Color(0xFFFFE2E2),
        statusColor: const Color(0xFF991B1B),
        valueAmount: 96.00,
        isSelected: true, // Selected in image
      ),
      WebInventoryLotItem(
        id: '5',
        product: 'Pão de Forma Integral',
        category: 'Padaria',
        quantity: 10,
        expirationDate: '24/11/2026',
        status: 'Atenção',
        statusBg: const Color(0xFFFEF3C7),
        statusColor: const Color(0xFF92400E),
        valueAmount: 70.00,
        isSelected: false,
      ),
      WebInventoryLotItem(
        id: '6',
        product: 'Ração Úmida Sachê 85g',
        category: 'Pet',
        quantity: 30,
        expirationDate: '26/11/2026',
        status: 'Atenção',
        statusBg: const Color(0xFFFEF3C7),
        statusColor: const Color(0xFF92400E),
        valueAmount: 90.00,
        isSelected: false,
      ),
      WebInventoryLotItem(
        id: '7',
        product: 'Requeijão Cremoso 200g',
        category: 'Laticínios',
        quantity: 15,
        expirationDate: '03/12/2026',
        status: 'Em dia',
        statusBg: const Color(0xFFDCFCE7),
        statusColor: const Color(0xFF166534),
        valueAmount: 105.00,
        isSelected: false,
      ),
      WebInventoryLotItem(
        id: '8',
        product: 'Petisco Dental Cães',
        category: 'Pet',
        quantity: 20,
        expirationDate: '05/01/2027',
        status: 'Em dia',
        statusBg: const Color(0xFFDCFCE7),
        statusColor: const Color(0xFF166534),
        valueAmount: 200.00,
        isSelected: false,
      ),
    ];
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<WebInventoryLotItem> get _filteredLots {
    return _lots.where((lot) {
      final matchesStatus = _statusFilter == 'Todos' || lot.status == _statusFilter;
      final matchesQuery = _searchQuery.isEmpty ||
          lot.product.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          lot.category.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesStatus && matchesQuery;
    }).toList();
  }

  List<WebInventoryLotItem> get _selectedLots => _lots.where((l) => l.isSelected).toList();

  double get _selectedTotalValue => _selectedLots.fold(0, (sum, item) => sum + item.valueAmount);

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Title & Actions Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Estoque e Validades',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '179 lotes ativos · selecione lotes para agir em conjunto',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Exportando dados em CSV/Excel...')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: darkTextColor,
                        elevation: 1,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Exportar',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: widget.onNewLot ?? () {},
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text(
                        'Novo lote',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Search Bar + Segmented Status Filter Bar Row
            Row(
              children: [
                // Search Input Field
                Expanded(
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
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: const InputDecoration(
                        hintText: 'Buscar produto, categoria ou código...',
                        hintStyle: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                // Status Segmented Filter Bar
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: ['Todos', 'Críticos', 'Atenção', 'Em dia'].map((status) {
                      final isSelected = _statusFilter == status;
                      return InkWell(
                        onTap: () => setState(() => _statusFilter = status),
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 4,
                                    )
                                  ]
                                : null,
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: isSelected ? darkTextColor : const Color(0xFF64748B),
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Dark Action Banner for Selected Lots
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: _selectedLots.isEmpty ? 0.6 : 1.0,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_selectedLots.length} lote(s) selecionado(s) · R\$ ${_selectedTotalValue.toStringAsFixed(2).replaceAll('.', ',')}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: _selectedLots.isEmpty ? null : _createPromotionForSelected,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF59E0B),
                            foregroundColor: Colors.black,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Criar promoção',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _selectedLots.isEmpty ? null : _markSelectedAsSold,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Marcar como vendido',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _selectedLots.isEmpty ? null : _discardSelected,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEF4444),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Descartar',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Table of Lots
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(Colors.white),
                  dataRowMinHeight: 56,
                  dataRowMaxHeight: 56,
                  horizontalMargin: 12,
                  columnSpacing: 28,
                  columns: [
                    DataColumn(
                      label: Checkbox(
                        value: _filteredLots.isNotEmpty && _filteredLots.every((l) => l.isSelected),
                        activeColor: primaryGreen,
                        onChanged: (val) {
                          setState(() {
                            for (var lot in _filteredLots) {
                              lot.isSelected = val == true;
                            }
                          });
                        },
                      ),
                    ),
                    const DataColumn(
                      label: Text('Produto', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                    const DataColumn(
                      label: Text('Categoria', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                    const DataColumn(
                      label: Text('Qtd.', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                    const DataColumn(
                      label: Text('Validade', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                    const DataColumn(
                      label: Text('Status', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                    const DataColumn(
                      label: Text('Valor em risco', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                    ),
                  ],
                  rows: List.generate(_filteredLots.length, (index) {
                    final lot = _filteredLots[index];

                    return DataRow(
                      selected: lot.isSelected,
                      color: WidgetStateProperty.resolveWith<Color?>((states) {
                        if (lot.isSelected) {
                          return const Color(0xFFF0FDF4); // Soft green highlight
                        }
                        return Colors.white;
                      }),
                      cells: [
                        DataCell(
                          Checkbox(
                            value: lot.isSelected,
                            activeColor: primaryGreen,
                            onChanged: (val) {
                              setState(() {
                                lot.isSelected = val == true;
                              });
                            },
                          ),
                        ),
                        DataCell(
                          Text(
                            lot.product,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                          ),
                        ),
                        DataCell(
                          Text(
                            lot.category,
                            style: const TextStyle(color: Color(0xFF94A3B8)),
                          ),
                        ),
                        DataCell(
                          Text(
                            '${lot.quantity}',
                            style: const TextStyle(color: darkTextColor, fontWeight: FontWeight.w500),
                          ),
                        ),
                        DataCell(
                          Text(
                            lot.expirationDate,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: lot.statusBg,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              lot.status,
                              style: TextStyle(
                                color: lot.statusColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            lot.formattedValue,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
