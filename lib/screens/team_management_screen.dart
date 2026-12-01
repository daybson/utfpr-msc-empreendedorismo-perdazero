import 'package:flutter/material.dart';

class TeamMember {
  final String name;
  final String role;
  final int monthLots;
  final String lastAccess;
  final String permission;
  final Color avatarBgColor;
  final String avatarLetter;

  TeamMember({
    required this.name,
    required this.role,
    required this.monthLots,
    required this.lastAccess,
    required this.permission,
    required this.avatarBgColor,
    required this.avatarLetter,
  });
}

class TeamManagementScreen extends StatefulWidget {
  const TeamManagementScreen({super.key});

  @override
  State<TeamManagementScreen> createState() => _TeamManagementScreenState();
}

class _TeamManagementScreenState extends State<TeamManagementScreen> {
  final List<TeamMember> _members = [
    TeamMember(
      name: 'Carlos Mendes',
      role: 'Dono',
      monthLots: 12,
      lastAccess: 'agora',
      permission: 'Acesso total',
      avatarBgColor: const Color(0xFF0F172A),
      avatarLetter: 'C',
    ),
    TeamMember(
      name: 'João Silva',
      role: 'Funcionário',
      monthLots: 96,
      lastAccess: 'há 10 min',
      permission: 'Cadastrar e girar',
      avatarBgColor: const Color(0xFF00B779),
      avatarLetter: 'J',
    ),
    TeamMember(
      name: 'Maria Souza',
      role: 'Funcionário',
      monthLots: 71,
      lastAccess: 'há 32 min',
      permission: 'Cadastrar e girar',
      avatarBgColor: const Color(0xFFF59E0B),
      avatarLetter: 'M',
    ),
    TeamMember(
      name: 'Ana Lima',
      role: 'Funcionário',
      monthLots: 44,
      lastAccess: 'ontem',
      permission: 'Somente consulta',
      avatarBgColor: const Color(0xFF8B5CF6),
      avatarLetter: 'A',
    ),
  ];

  void _showInviteDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    String selectedRole = 'Cadastrar e girar';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Convidar funcionário', style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Nome do funcionário',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'E-mail',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: selectedRole,
                  decoration: const InputDecoration(
                    labelText: 'Permissão',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Cadastrar e girar', child: Text('Cadastrar e girar')),
                    DropdownMenuItem(value: 'Somente consulta', child: Text('Somente consulta')),
                  ],
                  onChanged: (val) {
                    if (val != null) selectedRole = val;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Convite enviado com sucesso!'),
                    backgroundColor: Color(0xFF00B779),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00B779),
                foregroundColor: Colors.white,
              ),
              child: const Text('Enviar Convite'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
    const darkTextColor = Color(0xFF1E293B);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Responsive Top Header Row / Column
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 600;

                if (isMobile) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Equipe',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: darkTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '4 pessoas com acesso ao app da loja',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _showInviteDialog,
                          icon: const Icon(Icons.add, size: 20),
                          label: const Text(
                            'Convidar funcionário',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryGreen,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Equipe',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: darkTextColor,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '4 pessoas com acesso ao app da loja',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: _showInviteDialog,
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text(
                        'Convidar funcionário',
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
                );
              },
            ),

            const SizedBox(height: 24),

            // Top 4 Metric KPI Cards Grid (Responsive AspectRatio & CrossAxisCount)
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 900;
                return GridView.count(
                  crossAxisCount: isWide ? 4 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: isWide ? 1.8 : 1.25, // 1.25 provides plenty of height on mobile!
                  children: [
                    _buildKpiCard(
                      label: 'Membros ativos',
                      value: '4',
                      subtext: '1 dono · 3 funcion.',
                      valueColor: darkTextColor,
                    ),
                    _buildKpiCard(
                      label: 'Cadastrados hoje',
                      value: '31',
                      subtext: '+9 vs. ontem',
                      valueColor: primaryGreen,
                    ),
                    _buildKpiCard(
                      label: 'Giros registrados',
                      value: '57',
                      subtext: 'Vendido, descarte...',
                      valueColor: darkTextColor,
                    ),
                    _buildKpiCard(
                      label: 'Convites pendentes',
                      value: '1',
                      subtext: 'Aguardando aceite',
                      valueColor: const Color(0xFFB45309),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 28),

            // Main Content Area (Table + Recent Activity Side Widget)
            LayoutBuilder(
              builder: (context, constraints) {
                final isDesktop = constraints.maxWidth >= 1000;

                if (isDesktop) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Table Left (Flex 7)
                      Expanded(
                        flex: 7,
                        child: _buildMembersTable(),
                      ),

                      const SizedBox(width: 24),

                      // Side Widget Right (Flex 3)
                      Expanded(
                        flex: 3,
                        child: _buildRecentActivityCard(),
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    _buildMembersTable(),
                    const SizedBox(height: 24),
                    _buildRecentActivityCard(),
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
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: valueColor,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtext,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF94A3B8),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildMembersTable() {
    const darkTextColor = Color(0xFF1E293B);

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
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(Colors.white),
          dataRowMinHeight: 60,
          dataRowMaxHeight: 60,
          horizontalMargin: 0,
          columnSpacing: 24,
          columns: const [
            DataColumn(
              label: Text('Pessoa', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
            ),
            DataColumn(
              label: Text('Perfil', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
            ),
            DataColumn(
              label: Text('Lotes no mês', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
            ),
            DataColumn(
              label: Text('Último acesso', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
            ),
            DataColumn(
              label: Text('Permissões', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.bold)),
            ),
          ],
          rows: _members.map((member) {
            return DataRow(
              cells: [
                DataCell(
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: member.avatarBgColor,
                        child: Text(
                          member.avatarLetter,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        member.name,
                        style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                DataCell(
                  Text(
                    member.role,
                    style: const TextStyle(color: Color(0xFF475569)),
                  ),
                ),
                DataCell(
                  Text(
                    '${member.monthLots}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: darkTextColor),
                  ),
                ),
                DataCell(
                  Text(
                    member.lastAccess,
                    style: const TextStyle(color: Color(0xFF64748B)),
                  ),
                ),
                DataCell(
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      member.permission,
                      style: const TextStyle(
                        color: darkTextColor,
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
    );
  }

  Widget _buildRecentActivityCard() {
    const darkTextColor = Color(0xFF1E293B);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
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
            'Atividade recente',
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
          const Divider(height: 24, color: Color(0xFFF1F5F9)),
          const Text(
            'Ana consultou a lista de vencimentos ontem',
            style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
          ),
        ],
      ),
    );
  }
}
