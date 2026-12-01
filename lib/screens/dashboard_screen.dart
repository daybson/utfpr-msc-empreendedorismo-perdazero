import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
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
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
    const darkHeaderBg = Color(0xFF0D1829);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Dark Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 50, bottom: 28, left: 24, right: 24),
              decoration: const BoxDecoration(
                color: darkHeaderBg,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Greeting & Title Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Olá, Carlos',
                            style: TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Tela Inicial',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.home_outlined,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Economia este mês Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E2B3E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.05),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Economia este mês',
                              style: TextStyle(
                                color: Color(0xFF94A3B8),
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'R\$ 680,00',
                              style: TextStyle(
                                color: primaryGreen,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF064E3B),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Meta atingida!',
                            style: TextStyle(
                              color: primaryGreen,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Action Cards List Section
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),

                      // Card 1: Produtos perto do vencimento
                      _buildActionCard(
                        context,
                        icon: Icons.timer_outlined,
                        iconColor: const Color(0xFFEF4444),
                        iconBgColor: const Color(0xFFFFE2E2),
                        title: 'Produtos perto do vencimento',
                        subtitle: '3 vencem hoje · 14 em 7 dias',
                        onTap: onNavigateToAlerts,
                      ),

                      const SizedBox(height: 16),

                      // Card 2: Cadastrar Produto
                      _buildActionCard(
                        context,
                        icon: Icons.qr_code_scanner_rounded,
                        iconColor: primaryGreen,
                        iconBgColor: const Color(0xFFE6F8F1),
                        title: 'Cadastrar Produto',
                        subtitle: 'Escaneie ou digite em segundos',
                        onTap: onNavigateToRegister,
                      ),

                      const SizedBox(height: 16),

                      // Card 3: Lista de Produtos Cadastrados (Estoque)
                      _buildActionCard(
                        context,
                        icon: Icons.format_list_bulleted_rounded,
                        iconColor: const Color(0xFF3B82F6),
                        iconBgColor: const Color(0xFFEBF5FF),
                        title: 'Lista de Produtos Cadastrados',
                        subtitle: '179 lotes ativos na loja',
                        onTap: onNavigateToInventory,
                      ),

                      const SizedBox(height: 16),

                      // Card 4: Relatório de Perdas
                      _buildActionCard(
                        context,
                        icon: Icons.bar_chart_rounded,
                        iconColor: const Color(0xFF8B5CF6),
                        iconBgColor: const Color(0xFFF3E8FF),
                        title: 'Relatório de Perdas',
                        subtitle: 'Economia, gráficos e estatísticas',
                        onTap: onNavigateToReports,
                      ),

                      const SizedBox(height: 16),

                      // Card 5: Gestão de Equipe
                      _buildActionCard(
                        context,
                        icon: Icons.people_alt_rounded,
                        iconColor: const Color(0xFFF59E0B),
                        iconBgColor: const Color(0xFFFEF3C7),
                        title: 'Gestão de Equipe',
                        subtitle: '4 pessoas · Atividades recentes',
                        onTap: onNavigateToTeam,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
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
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(20),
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
        child: Row(
          children: [
            // Icon Container
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: iconColor,
                size: 28,
              ),
            ),

            const SizedBox(width: 16),

            // Text Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: darkTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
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
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
