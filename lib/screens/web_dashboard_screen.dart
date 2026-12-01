import 'package:flutter/material.dart';

class WebDashboardScreen extends StatefulWidget {
  final VoidCallback? onNavigateToInventory;
  final VoidCallback? onNavigateToRegister;

  const WebDashboardScreen({
    super.key,
    this.onNavigateToInventory,
    this.onNavigateToRegister,
  });

  @override
  State<WebDashboardScreen> createState() => _WebDashboardScreenState();
}

class _WebDashboardScreenState extends State<WebDashboardScreen> {
  int _selectedRowIndex = -1;

  final List<Map<String, dynamic>> _lots = [
    {
      'product': 'Queijo Mussarela Fatiado',
      'category': 'Frios',
      'qty': 6,
      'date': '21/11/2026',
      'status': 'Crítico',
      'statusBg': const Color(0xFFFFE2E2),
      'statusColor': const Color(0xFF991B1B),
      'value': 'R\$ 54,00',
    },
    {
      'product': 'Presunto Cozido',
      'category': 'Frios',
      'qty': 8,
      'date': '21/11/2026',
      'status': 'Crítico',
      'statusBg': const Color(0xFFFFE2E2),
      'statusColor': const Color(0xFF991B1B),
      'value': 'R\$ 48,00',
    },
    {
      'product': 'Iogurte Natural 170g',
      'category': 'Laticínios',
      'qty': 24,
      'date': '22/11/2026',
      'status': 'Crítico',
      'statusBg': const Color(0xFFFFE2E2),
      'statusColor': const Color(0xFF991B1B),
      'value': 'R\$ 96,00',
    },
    {
      'product': 'Pão de Forma Integral',
      'category': 'Padaria',
      'qty': 10,
      'date': '24/11/2026',
      'status': 'Atenção',
      'statusBg': const Color(0xFFFEF3C7),
      'statusColor': const Color(0xFF92400E),
      'value': 'R\$ 70,00',
    },
    {
      'product': 'Ração Úmida Sachê 85g',
      'category': 'Pet',
      'qty': 30,
      'date': '26/11/2026',
      'status': 'Atenção',
      'statusBg': const Color(0xFFFEF3C7),
      'statusColor': const Color(0xFF92400E),
      'value': 'R\$ 90,00',
    },
    {
      'product': 'Requeijão Cremoso 200g',
      'category': 'Laticínios',
      'qty': 15,
      'date': '03/12/2026',
      'status': 'Em dia',
      'statusBg': const Color(0xFFDCFCE7),
      'statusColor': const Color(0xFF166534),
      'value': 'R\$ 105,00',
    },
    {
      'product': 'Petisco Dental Cães',
      'category': 'Pet',
      'qty': 20,
      'date': '05/01/2027',
      'status': 'Em dia',
      'statusBg': const Color(0xFFDCFCE7),
      'statusColor': const Color(0xFF166534),
      'value': 'R\$ 200,00',
    },
  ];

  void _createPromotion() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Promoção criada para os itens selecionados!'),
        backgroundColor: Color(0xFF00B779),
      ),
    );
  }

  void _discardLot() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registro de descarte efetuado com sucesso!'),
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
            // Header
            const Text(
              'Visão Geral',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: darkTextColor,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Mercadinho Boa Compra · novembro de 2026',
              style: TextStyle(
                fontSize: 15,
                color: Color(0xFF64748B),
              ),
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
                      label: 'Valor em Risco na Semana',
                      value: 'R\$ 410,00',
                      valueColor: const Color(0xFFB45309),
                    ),
                    _buildKpiCard(
                      label: 'Total Economizado no Mês',
                      value: 'R\$ 680,00',
                      valueColor: primaryGreen,
                    ),
                    _buildKpiCard(
                      label: 'Índice de Perda',
                      value: '1,8%',
                      valueColor: darkTextColor,
                    ),
                    _buildKpiCard(
                      label: 'Total de Lotes Ativos',
                      value: '179',
                      valueColor: darkTextColor,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 28),

            // Main Content Area (Table + Side Panels)
            LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 1000;

                if (isDesktop) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Table Card Left (Flex 7)
                      Expanded(
                        flex: 7,
                        child: _buildTableCard(),
                      ),

                      const SizedBox(width: 24),

                      // Side Widgets Right (Flex 3)
                      Expanded(
                        flex: 3,
                        child: Column(
                          children: [
                            _buildTeamActivityCard(),
                            const SizedBox(height: 20),
                            _buildSmartRestockCard(),
                          ],
                        ),
                      ),
                    ],
                  );
                }

                // Mobile/Tablet Stack
                return Column(
                  children: [
                    _buildTableCard(),
                    const SizedBox(height: 24),
                    _buildTeamActivityCard(),
                    const SizedBox(height: 20),
                    _buildSmartRestockCard(),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCard({
    required String label,
    required String value,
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
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableCard() {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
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
          // Table Title + Action Buttons Wrap
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              const Text(
                'Lotes por validade',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: _createPromotion,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFEF3C7),
                      foregroundColor: const Color(0xFF92400E),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Criar promoção',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _discardLot,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFEE2E2),
                      foregroundColor: const Color(0xFF991B1B),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Descartar lote',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Table Header & Rows
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(Colors.white),
              dataRowMinHeight: 52,
              dataRowMaxHeight: 52,
              horizontalMargin: 0,
              columnSpacing: 24,
              columns: const [
                DataColumn(
                  label: Text('Produto', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Categoria', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Qtd.', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Validade', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Status', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
                DataColumn(
                  label: Text('Valor em risco', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
                ),
              ],
              rows: List.generate(_lots.length, (index) {
                final lot = _lots[index];
                final isSelected = _selectedRowIndex == index;

                return DataRow(
                  selected: isSelected,
                  onSelectChanged: (val) {
                    setState(() {
                      _selectedRowIndex = val == true ? index : -1;
                    });
                  },
                  cells: [
                    DataCell(
                      Text(
                        lot['product'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                      ),
                    ),
                    DataCell(
                      Text(
                        lot['category'],
                        style: const TextStyle(color: Color(0xFF94A3B8)),
                      ),
                    ),
                    DataCell(
                      Text(
                        '${lot['qty']}',
                        style: const TextStyle(color: darkTextColor, fontWeight: FontWeight.w500),
                      ),
                    ),
                    DataCell(
                      Text(
                        lot['date'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                      ),
                    ),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: lot['statusBg'],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          lot['status'],
                          style: TextStyle(
                            color: lot['statusColor'],
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        lot['value'],
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamActivityCard() {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      width: double.infinity,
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
            'Atividade da equipe',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'João registrou 24 iogurtes há 10 min',
            style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
          ),
          const Divider(height: 24, color: Color(0xFFF1F5F9)),
          const Text(
            'Maria marcou 6 queijos como vendidos há 32 min',
            style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
          ),
          const Divider(height: 24, color: Color(0xFFF1F5F9)),
          const Text(
            'João descartou 2 pães de forma há 1 h',
            style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
          ),
        ],
      ),
    );
  }

  Widget _buildSmartRestockCard() {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      width: double.infinity,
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
            'Reposição inteligente',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: darkTextColor,
            ),
          ),
          const SizedBox(height: 16),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 14, height: 1.4),
              children: [
                TextSpan(
                  text: 'Iogurte Natural: ',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309)),
                ),
                TextSpan(
                  text: 'reduza o próximo pedido em 20%',
                  style: TextStyle(color: Color(0xFFB45309)),
                ),
              ],
            ),
          ),
          const Divider(height: 24, color: Color(0xFFF1F5F9)),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 14, height: 1.4),
              children: [
                TextSpan(
                  text: 'Ração Úmida Sachê: ',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309)),
                ),
                TextSpan(
                  text: 'estoque alto, faça promoção',
                  style: TextStyle(color: Color(0xFFB45309)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
