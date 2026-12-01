import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback onNavigateToRegister;
  final VoidCallback onNavigateToInventory;
  final VoidCallback onNavigateToAlerts;
  final VoidCallback onNavigateToReports;
  final VoidCallback onNavigateToTeam;

  const DashboardScreen({
    super.key,
    required this.onNavigateToRegister,
    required this.onNavigateToInventory,
    required this.onNavigateToAlerts,
    required this.onNavigateToReports,
    required this.onNavigateToTeam,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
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
      'selected': false,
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
      'selected': false,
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
      'selected': false,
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
      'selected': false,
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
      'selected': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
    const darkTextColor = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Olá, Carlos',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Visão Geral',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: darkTextColor,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: primaryGreen.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      'Mercadinho Boa Compra',
                      style: TextStyle(
                        color: primaryGreen,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Top 4 Metric KPI Cards Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 900;
                  return GridView.count(
                    crossAxisCount: isWide ? 4 : 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: isWide ? 1.8 : 1.3,
                    children: [
                      _buildKpiCard(
                        label: 'Valor em Risco na Semana',
                        value: 'R\$ 410,00',
                        subtext: 'Atenção nos lotes',
                        valueColor: const Color(0xFFB45309),
                      ),
                      _buildKpiCard(
                        label: 'Total Economizado no Mês',
                        value: 'R\$ 680,00',
                        subtext: '+11% vs. outubro',
                        valueColor: primaryGreen,
                      ),
                      _buildKpiCard(
                        label: 'Índice de Perda',
                        value: '1,8%',
                        subtext: 'Meta: < 2,0%',
                        valueColor: darkTextColor,
                      ),
                      _buildKpiCard(
                        label: 'Total de Lotes Ativos',
                        value: '179',
                        subtext: 'Em estoque',
                        valueColor: darkTextColor,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 24),

              // Quick Action Cards on Mobile / Middle Layout on Web
              LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 1000;

                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Table Left
                        Expanded(
                          flex: 7,
                          child: _buildTableCard(),
                        ),
                        const SizedBox(width: 20),
                        // Side Panels Right
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              _buildTeamActivityCard(),
                              const SizedBox(height: 16),
                              _buildSmartRestockCard(),
                            ],
                          ),
                        ),
                      ],
                    );
                  }

                  // Mobile Layout Stack (Cards Ordered EXACTLY as the Menu!)
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ações e Atalhos',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: darkTextColor,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 1. Estoque e Validades
                      _buildActionCard(
                        context,
                        icon: Icons.inventory_2_outlined,
                        iconColor: const Color(0xFF3B82F6),
                        iconBgColor: const Color(0xFFEBF5FF),
                        title: 'Estoque e Validades',
                        subtitle: '179 lotes ativos · Ações em lote',
                        onTap: widget.onNavigateToInventory,
                      ),

                      const SizedBox(height: 12),

                      // 2. Produtos Vencendo
                      _buildActionCard(
                        context,
                        icon: Icons.timer_outlined,
                        iconColor: const Color(0xFFEF4444),
                        iconBgColor: const Color(0xFFFFE2E2),
                        title: 'Produtos Vencendo',
                        subtitle: '3 vencem hoje · 14 em 7 dias',
                        onTap: widget.onNavigateToAlerts,
                      ),

                      const SizedBox(height: 12),

                      // 3. Relatório de Perdas
                      _buildActionCard(
                        context,
                        icon: Icons.bar_chart_rounded,
                        iconColor: const Color(0xFF8B5CF6),
                        iconBgColor: const Color(0xFFF3E8FF),
                        title: 'Relatório de Perdas',
                        subtitle: 'Economia, gráficos e estatísticas',
                        onTap: widget.onNavigateToReports,
                      ),

                      const SizedBox(height: 12),

                      // 4. Equipe
                      _buildActionCard(
                        context,
                        icon: Icons.people_alt_rounded,
                        iconColor: const Color(0xFFF59E0B),
                        iconBgColor: const Color(0xFFFEF3C7),
                        title: 'Equipe',
                        subtitle: '4 pessoas · Atividades recentes',
                        onTap: widget.onNavigateToTeam,
                      ),

                      const SizedBox(height: 12),

                      // 5. Cadastrar Lote
                      _buildActionCard(
                        context,
                        icon: Icons.qr_code_scanner_rounded,
                        iconColor: primaryGreen,
                        iconBgColor: const Color(0xFFE6F8F1),
                        title: 'Cadastrar Lote',
                        subtitle: 'Escaneie ou digite em segundos',
                        onTap: widget.onNavigateToRegister,
                      ),

                      const SizedBox(height: 20),

                      _buildTeamActivityCard(),
                      const SizedBox(height: 16),
                      _buildSmartRestockCard(),
                    ],
                  );
                },
              ),
            ],
          ),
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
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
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: valueColor,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtext,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF94A3B8),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    const darkTextColor = Color(0xFF1E293B);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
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
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFFCBD5E1),
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableCard() {
    const darkTextColor = Color(0xFF1E293B);
    const primaryGreen = Color(0xFF00B779);

    final allSelected = _lots.every((l) => l['selected'] == true);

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
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              const Text(
                'Lotes por validade',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: darkTextColor,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Promoção aplicada!'), backgroundColor: Color(0xFFF59E0B)),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFEF3C7),
                      foregroundColor: const Color(0xFF92400E),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Criar promoção', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Lote descartado!'), backgroundColor: Colors.red),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFEE2E2),
                      foregroundColor: const Color(0xFF991B1B),
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Descartar lote', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(Colors.white),
              dataRowMinHeight: 48,
              dataRowMaxHeight: 48,
              horizontalMargin: 0,
              columnSpacing: 20,
              columns: [
                DataColumn(
                  label: Checkbox(
                    value: allSelected,
                    activeColor: primaryGreen,
                    onChanged: (val) {
                      setState(() {
                        for (var lot in _lots) {
                          lot['selected'] = val == true;
                        }
                      });
                    },
                  ),
                ),
                const DataColumn(label: Text('Produto', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
                const DataColumn(label: Text('Categoria', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
                const DataColumn(label: Text('Qtd.', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
                const DataColumn(label: Text('Validade', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
                const DataColumn(label: Text('Status', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
                const DataColumn(label: Text('Valor em risco', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold))),
              ],
              rows: List.generate(_lots.length, (index) {
                final lot = _lots[index];
                final isSelected = lot['selected'] == true;

                return DataRow(
                  selected: isSelected,
                  cells: [
                    DataCell(
                      Checkbox(
                        value: isSelected,
                        activeColor: primaryGreen,
                        onChanged: (val) {
                          setState(() {
                            lot['selected'] = val == true;
                          });
                        },
                      ),
                    ),
                    DataCell(Text(lot['product'], style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor))),
                    DataCell(Text(lot['category'], style: const TextStyle(color: Color(0xFF94A3B8)))),
                    DataCell(Text('${lot['qty']}', style: const TextStyle(color: darkTextColor, fontWeight: FontWeight.w500))),
                    DataCell(Text(lot['date'], style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor))),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: lot['statusBg'], borderRadius: BorderRadius.circular(10)),
                        child: Text(lot['status'], style: TextStyle(color: lot['statusColor'], fontWeight: FontWeight.bold, fontSize: 11)),
                      ),
                    ),
                    DataCell(Text(lot['value'], style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor))),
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
        children: const [
          Text('Atividade da equipe', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkTextColor)),
          SizedBox(height: 12),
          Text('João registrou 24 iogurtes há 10 min', style: TextStyle(fontSize: 13, color: Color(0xFF475569))),
          Divider(height: 20, color: Color(0xFFF1F5F9)),
          Text('Maria marcou 6 queijos como vendidos há 32 min', style: TextStyle(fontSize: 13, color: Color(0xFF475569))),
          Divider(height: 20, color: Color(0xFFF1F5F9)),
          Text('João descartou 2 pães de forma há 1 h', style: TextStyle(fontSize: 13, color: Color(0xFF475569))),
        ],
      ),
    );
  }

  Widget _buildSmartRestockCard() {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      width: double.infinity,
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
        children: [
          const Text('Reposição inteligente', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkTextColor)),
          const SizedBox(height: 12),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 13, height: 1.4),
              children: [
                TextSpan(text: 'Iogurte Natural: ', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309))),
                TextSpan(text: 'reduza o próximo pedido em 20%', style: TextStyle(color: Color(0xFFB45309))),
              ],
            ),
          ),
          const Divider(height: 20, color: Color(0xFFF1F5F9)),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 13, height: 1.4),
              children: [
                TextSpan(text: 'Ração Úmida Sachê: ', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309))),
                TextSpan(text: 'estoque alto, faça promoção', style: TextStyle(color: Color(0xFFB45309))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
