import 'package:flutter/material.dart';

class ReportsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const ReportsScreen({
    super.key,
    this.onBack,
  });

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String _selectedPeriod = 'Nov 2026';

  final List<String> _periods = [
    'Nov 2026',
    'Out 2026',
    'Set 2026',
    'Ago 2026',
  ];

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
    const primaryRed = Color(0xFFEF4444);
    const darkTextColor = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Relatório de Perdas', style: TextStyle(fontWeight: FontWeight.bold, color: darkTextColor)),
        leading: widget.onBack != null
            ? IconButton(
                icon: const Icon(Icons.chevron_left_rounded, color: darkTextColor, size: 28),
                onPressed: widget.onBack,
              )
            : null,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedPeriod,
                style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor, fontSize: 13),
                items: _periods.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedPeriod = val);
                },
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top 4 KPI Grid (2x2 on Mobile)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
              children: [
                _buildKpiCard('Perdas no mês', 'R\$ 42,50', '-38% vs. outubro', const Color(0xFFDC2626)),
                _buildKpiCard('Dinheiro salvo', 'R\$ 680,00', '+11% vs. outubro', primaryGreen),
                _buildKpiCard('Índice de perda', '1,8%', 'Meta: < 2%', darkTextColor),
                _buildKpiCard('Descartados', '23 un.', 'Eram 41 em out.', darkTextColor),
              ],
            ),

            const SizedBox(height: 20),

            // Bar Chart Card "Dinheiro salvo x descartado"
            Container(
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Salvo × descartado',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkTextColor),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.circle, color: primaryGreen, size: 10),
                          SizedBox(width: 4),
                          Text('Salvo', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primaryGreen)),
                          SizedBox(width: 10),
                          Icon(Icons.circle, color: primaryRed, size: 10),
                          SizedBox(width: 4),
                          Text('Descartado', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primaryRed)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 140,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _buildBarGroup('Jun', 0.45, 0.18),
                        _buildBarGroup('Jul', 0.55, 0.15),
                        _buildBarGroup('Ago', 0.65, 0.12),
                        _buildBarGroup('Set', 0.75, 0.10),
                        _buildBarGroup('Out', 0.85, 0.07),
                        _buildBarGroup('Nov', 0.95, 0.05),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Perdas por Categoria Card
            Container(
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
                  const Text(
                    'Perdas por categoria',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkTextColor),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryProgressRow('Laticínios', 'R\$ 18,00', 0.85),
                  const SizedBox(height: 12),
                  _buildCategoryProgressRow('Padaria', 'R\$ 12,50', 0.60),
                  const SizedBox(height: 12),
                  _buildCategoryProgressRow('Frios', 'R\$ 8,00', 0.40),
                  const SizedBox(height: 12),
                  _buildCategoryProgressRow('Pet', 'R\$ 4,00', 0.20),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Atenção na compra — o que mais vence
            Container(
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
                  const Text(
                    'Atenção na compra — o que mais vence',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkTextColor),
                  ),
                  const SizedBox(height: 16),
                  _buildAdviceTile('Iogurte Natural 170g', '38 un. vencidas', 'R\$ 76,00', 'Pedir 20% menos'),
                  const Divider(height: 20, color: Color(0xFFF1F5F9)),
                  _buildAdviceTile('Pão de Forma Integral', '22 un. vencidas', 'R\$ 44,00', 'Pedir 15% menos'),
                  const Divider(height: 20, color: Color(0xFFF1F5F9)),
                  _buildAdviceTile('Queijo Mussarela Fatiado', '14 un. vencidas', 'R\$ 63,00', 'Pedir 10% menos'),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCard(String label, String value, String subtext, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B), fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: valueColor)),
          const SizedBox(height: 2),
          Text(subtext, style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
        ],
      ),
    );
  }

  Widget _buildBarGroup(String month, double savedHeight, double discardedHeight) {
    const primaryGreen = Color(0xFF00B779);
    const primaryRed = Color(0xFFEF4444);

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 14,
              height: 110 * savedHeight,
              decoration: const BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ),
            const SizedBox(width: 3),
            Container(
              width: 14,
              height: 110 * discardedHeight,
              decoration: const BoxDecoration(
                color: primaryRed,
                borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(month, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF64748B))),
      ],
    );
  }

  Widget _buildCategoryProgressRow(String title, String val, double percent) {
    const darkTextColor = Color(0xFF1E293B);
    const primaryRed = Color(0xFFEF4444);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: darkTextColor)),
            Text(val, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: darkTextColor)),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: percent,
          color: primaryRed,
          backgroundColor: const Color(0xFFF1F5F9),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildAdviceTile(String name, String sub, String loss, String suggestion) {
    const darkTextColor = Color(0xFF1E293B);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: darkTextColor)),
            Text(loss, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFFDC2626))),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(sub, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                suggestion,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF92400E)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
