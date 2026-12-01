import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _emailNotifications = true;
  bool _pushAlerts = true;
  String _selectedStore = 'Loja Matriz — Centro';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Perfil do Usuário
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: theme.colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const ListTile(
              contentPadding: EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 28,
                child: Icon(Icons.person, size: 32),
              ),
              title: Text('Gerente Operacional', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              subtitle: Text('gerencia@perdazero.com.br\nNível de Acesso: Administrador'),
            ),
          ),

          const SizedBox(height: 20),

          Text('Geral & Unidade', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: theme.colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.storefront_outlined),
                  title: const Text('Unidade Selecionada'),
                  trailing: DropdownButton<String>(
                    value: _selectedStore,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(value: 'Loja Matriz — Centro', child: Text('Loja Matriz — Centro')),
                      DropdownMenuItem(value: 'Filial 02 — Zona Sul', child: Text('Filial 02 — Zona Sul')),
                      DropdownMenuItem(value: 'Filial 03 — Zona Norte', child: Text('Filial 03 — Zona Norte')),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _selectedStore = val);
                    },
                  ),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Modo Escuro / Tema'),
                  subtitle: const Text('Alternar visual escuro/claro'),
                  value: widget.isDarkMode,
                  onChanged: widget.onToggleDarkMode,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Text('Notificações e Alertas', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),

          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: theme.colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Alertas de Validade Próxima'),
                  subtitle: const Text('Notificar quando produtos entrarem no prazo crítico (3 dias)'),
                  value: _pushAlerts,
                  onChanged: (val) => setState(() => _pushAlerts = val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.email_outlined),
                  title: const Text('Relatório Semanal por E-mail'),
                  subtitle: const Text('Receber resumo de perdas e economias no e-mail'),
                  value: _emailNotifications,
                  onChanged: (val) => setState(() => _emailNotifications = val),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
