import 'package:flutter/material.dart';

class ReportsWebScreen extends StatefulWidget {
  const ReportsWebScreen({super.key});

  @override
  State<ReportsWebScreen> createState() => _ReportsWebScreenState();
}

class _ReportsWebScreenState extends State<ReportsWebScreen> {
  String _selectedPeriod = 'Nov 2026';

  final List<String> _periods = [
    'Nov 2026',
    'Out 2026',
    'Set 2026',
    'Ago 2026',
    'Jul 2026',
    'Jun 2026',
  ];

  void _downloadPdf() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gerando e baixando relatório em PDF...'),
        backgroundColor: Color(0xFF0F172A),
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
            // Top Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Relatório de Perdas',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: darkTextColor,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Últimos 6 meses · Mercadinho Boa Compra',
                      style: TextStyle(
                        fontSize: 15,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedPeriod,
                          style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor, fontSize: 14),
                          items: _periods.map((period) {
                            return DropdownMenuItem(value: period, child: Text(period));
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedPeriod = val);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: _downloadPdf,
                      icon: const Icon(Icons.file_download_outlined, size: 18),
                      label: const Text(
                        'Baixar PDF',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F172A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Top 4 Metric KPI Cards Row
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 900;
                return GridView.count(
                  crossAxisCount: isWide ? 4 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isWide ? 1.8 : 2.2,
                  children: [
                    _buildKpiCard(
                      label: 'Perdas no mês',
                      value: 'R\$ 42,50',
                      subtext: '-38% vs. outubro',
                      valueColor: const Color(0xFFDC2626),
                    ),
                    _buildKpiCard(
                      label: 'Dinheiro salvo',
                      value: 'R\$ 680,00',
                      subtext: '+11% vs. outubro',
                      valueColor: primaryGreen,
                    ),
                    _buildKpiCard(
                      label: 'Índice de perda',
                      value: '1,8%',
                      subtext: 'Meta: abaixo de 2%',
                      valueColor: darkTextColor,
                    ),
                    _buildKpiCard(
                      label: 'Itens descartados',
                      value: '23 un.',
                      subtext: 'Eram 41 em outubro',
                      valueColor: darkTextColor,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 28),

            // Middle Area (Bar Chart + Losses by Category Side Card)
            LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 1000;

                if (isDesktop) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Bar Chart Left (Flex 7)
                      Expanded(
                        flex: 7,
                        child: _buildComparisonChartCard(),
                      ),

                      const SizedBox(width: 24),

                      // Category Losses Right (Flex 3)
                      Expanded(
                        flex: 3,
                        child: _buildCategoryLossesCard(),
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    _buildComparisonChartCard(),
                    const SizedBox(height: 24),
                    _buildCategoryLossesCard(),
                  ],
                );
              },
            ),

            const SizedBox(height: 28),

            // Bottom Section: "Atenção na compra — o que mais vence"
            _buildPurchasingAdviceTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCard({
    required String label,
    required String value,
    required String subtext,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: valueColor,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtext,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonChartCard() {
    const primaryGreen = Color(0xFF00B779);
    const primaryRed = Color(0xFFEF4444);
    const darkTextColor = Color(0xFF1E293B);

    final List<Map<String, dynamic>> monthlyData = [
      {'month': 'Jun', 'saved': 0.40, 'discarded': 0.15},
      {'month': 'Jul', 'saved': 0.50, 'discarded': 0.12},
      {'month': 'Ago', 'saved': 0.60, 'discarded': 0.10},
      {'month': 'Set', 'saved': 0.70, 'discarded': 0.08},
      {'month': 'Out', 'saved': 0.80, 'discarded': 0.06},
      {'month': 'Nov', 'saved': 0.95, 'discarded': 0.04},
    ];

    return Container(
      padding: const EdgeInsets.all(24),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title & Legend Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Dinheiro salvo × descartado',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              Row(
                children: [
                  Row(
                    children: [
                      Container(width: 12, height: 12, decoration: BoxDecoration(color: primaryGreen, borderRadius: BorderRadius.circular(3))),
                      const SizedBox(width: 6),
                      const Text('Salvo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: primaryGreen)),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Container(width: 12, height: 12, decoration: BoxDecoration(color: primaryRed, borderRadius: BorderRadius.circular(3))),
                      const SizedBox(width: 6),
                      const Text('Descartado', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: primaryRed)),
                    ],
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Custom Bar Chart Render
          SizedBox(
            height: 200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: monthlyData.map((data) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Green Salvo Bar
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 28,
                          height: 160 * (data['saved'] as double),
                          decoration: const BoxDecoration(
                            color: primaryGreen,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                          ),
                        ),
                        const SizedBox(width: 6),
                        // Red Descartado Bar
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 28,
                          height: 160 * (data['discarded'] as double),
                          decoration: const BoxDecoration(
                            color: primaryRed,
                            borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      data['month'] as String,
                      style: const TextStyle(
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryLossesCard() {
    const darkTextColor = Color(0xFF1E293B);
    const primaryRed = Color(0xFFEF4444);

    final categories = [
      {'name': 'Laticínios', 'val': 'R\$ 18,00', 'percent': 0.85},
      {'name': 'Padaria', 'val': 'R\$ 12,50', 'percent': 0.60},
      {'name': 'Frios', 'val': 'R\$ 8,00', 'percent': 0.40},
      {'name': 'Pet', 'val': 'R\$ 4,00', 'percent': 0.20},
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Perdas por categoria',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
          const SizedBox(height: 20),
          ...categories.map((cat) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        cat['name'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor, fontSize: 14),
                      ),
                      Text(
                        cat['val'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: cat['percent'] as double,
                    color: primaryRed,
                    backgroundColor: const Color(0xFFF1F5F9),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildPurchasingAdviceTable() {
    const darkTextColor = Color(0xFF1E293B);

    final List<Map<String, dynamic>> adviceData = [
      {
        'product': 'Iogurte Natural 170g',
        'expiredQty': 38,
        'lossValue': 'R\$ 76,00',
        'suggestion': 'Pedir 20% menos',
      },
      {
        'product': 'Pão de Forma Integral',
        'expiredQty': 22,
        'lossValue': 'R\$ 44,00',
        'suggestion': 'Pedir 15% menos',
      },
      {
        'product': 'Queijo Mussarela Fatiado',
        'expiredQty': 14,
        'lossValue': 'R\$ 63,00',
        'suggestion': 'Pedir 10% menos',
      },
    ];

    return Container(
      width: double.infinity,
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
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Atenção na compra — o que mais vence',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(Colors.white),
              dataRowMinHeight: 52,
              dataRowMaxHeight: 52,
              horizontalMargin: 0,
              columnSpacing: 48,
              columns: const [
                DataColumn(
                  label: Text('Produto', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Un. vencidas (3 meses)', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Prejuízo', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Sugestão', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
              ],
              rows: adviceData.map((row) {
                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        row['product'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                      ),
                    ),
                    DataCell(
                      Text(
                        '${row['expiredQty']}',
                        style: const TextStyle(color: Color(0xFF475569)),
                      ),
                    ),
                    DataCell(
                      Text(
                        row['lossValue'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFDC2626)),
                      ),
                    ),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          row['suggestion'],
                          style: const TextStyle(
                            color: Color(0xFF92400E),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
