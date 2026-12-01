import 'package:flutter/material.dart';

class LossRegistrationScreen extends StatefulWidget {
  const LossRegistrationScreen({super.key});

  @override
  State<LossRegistrationScreen> createState() => _LossRegistrationScreenState();
}

class _LossRegistrationScreenState extends State<LossRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedCategory = 'Hortifrúti';
  String? _selectedReason = 'Validade Expirada';
  final _productNameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitPriceController = TextEditingController();
  final _notesController = TextEditingController();

  final List<String> _categories = [
    'Hortifrúti',
    'Laticínios',
    'Padaria',
    'Açougue',
    'Bebidas',
    'Mercearia',
    'Outros',
  ];

  final List<String> _reasons = [
    'Validade Expirada',
    'Avaria no Transporte',
    'Armazenamento Inadequado',
    'Manipulação Errada',
    'Embalagem Danificada',
    'Furto / Desvio',
  ];

  @override
  void dispose() {
    _productNameController.dispose();
    _quantityController.dispose();
    _unitPriceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveLoss() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Perda registrada com sucesso!'),
          backgroundColor: Colors.green,
        ),
      );
      _productNameController.clear();
      _quantityController.clear();
      _unitPriceController.clear();
      _notesController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isWide = MediaQuery.of(context).size.width >= 700;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar Perda / Descarte'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: theme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      Text(
                        'Formulário de Registro de Perda',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Preencha os detalhes da perda para manter o estoque atualizado e alimentar os relatórios de desperdício.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                      ),
                      const SizedBox(height: 24),

                      // Nome do Produto
                      TextFormField(
                        controller: _productNameController,
                        decoration: const InputDecoration(
                          labelText: 'Nome do Produto / Insumo',
                          hintText: 'Ex: Tomate Italiano, Leite Desnatado 1L',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.shopping_bag_outlined),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Informe o nome do produto';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Dropdowns em Row se tela ampla
                      if (isWide)
                        Row(
                          children: [
                            Expanded(child: _buildCategoryDropdown()),
                            const SizedBox(width: 16),
                            Expanded(child: _buildReasonDropdown()),
                          ],
                        )
                      else ...[
                        _buildCategoryDropdown(),
                        const SizedBox(height: 16),
                        _buildReasonDropdown(),
                      ],

                      const SizedBox(height: 16),

                      // Quantidade e Preço Unitário
                      if (isWide)
                        Row(
                          children: [
                            Expanded(child: _buildQuantityField()),
                            const SizedBox(width: 16),
                            Expanded(child: _buildPriceField()),
                          ],
                        )
                      else ...[
                        _buildQuantityField(),
                        const SizedBox(height: 16),
                        _buildPriceField(),
                      ],

                      const SizedBox(height: 16),

                      // Observações
                      TextFormField(
                        controller: _notesController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Observações / Motivo Detalhado',
                          hintText: 'Descreva condições adicionais (ex: falha na câmara fria)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.notes_outlined),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Botão de Envio
                      SizedBox(
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: _saveLoss,
                          icon: const Icon(Icons.save_outlined),
                          label: const Text(
                            'Salvar Registro',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedCategory,
      decoration: const InputDecoration(
        labelText: 'Categoria',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.category_outlined),
      ),
      items: _categories.map((cat) {
        return DropdownMenuItem(value: cat, child: Text(cat));
      }).toList(),
      onChanged: (val) => setState(() => _selectedCategory = val),
    );
  }

  Widget _buildReasonDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedReason,
      decoration: const InputDecoration(
        labelText: 'Motivo da Perda',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.warning_amber_outlined),
      ),
      items: _reasons.map((r) {
        return DropdownMenuItem(value: r, child: Text(r));
      }).toList(),
      onChanged: (val) => setState(() => _selectedReason = val),
    );
  }

  Widget _buildQuantityField() {
    return TextFormField(
      controller: _quantityController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Quantidade Descartada (kg / un / Litros)',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.numbers_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Informe a quantidade';
        }
        return null;
      },
    );
  }

  Widget _buildPriceField() {
    return TextFormField(
      controller: _unitPriceController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: const InputDecoration(
        labelText: 'Custo Unitário (R\$)',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.attach_money_outlined),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Informe o custo unitário';
        }
        return null;
      },
    );
  }
}
