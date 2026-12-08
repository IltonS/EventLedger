import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/event_models.dart';
import '../theme/app_theme.dart';

class EventFormResult {
  const EventFormResult({
    required this.name,
    required this.budget,
    required this.notes,
  });

  final String name;
  final double budget;
  final String notes;
}

class ExpenseFormResult {
  const ExpenseFormResult({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.paymentDate,
    required this.isPaid,
    required this.paidTo,
    required this.notes,
  });

  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
  final DateTime? paymentDate;
  final bool isPaid;
  final String paidTo;
  final String notes;
}

class CategoryFormResult {
  const CategoryFormResult({
    required this.name,
    required this.icon,
    required this.color,
  });

  final String name;
  final IconData icon;
  final Color color;
}

void showAppSnackBar(
  BuildContext context, {
  required String message,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 4),
}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();

  messenger.showSnackBar(
    SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.floating,
      width: 480,
      duration: duration,
      showCloseIcon: true,
      action: actionLabel != null && onAction != null
          ? SnackBarAction(
              label: actionLabel,
              onPressed: () {
                messenger.hideCurrentSnackBar();
                onAction();
              },
            )
          : null,
    ),
  );

  Future.delayed(duration + const Duration(milliseconds: 300), () {
    if (context.mounted) {
      messenger.hideCurrentSnackBar();
    }
  });
}

Future<EventFormResult?> showEventFormDialog(
  BuildContext context, {
  PersonalEvent? existing,
}) {
  final isMobile = MediaQuery.sizeOf(context).width < 600;
  if (isMobile) {
    return showModalBottomSheet<EventFormResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _EventFormDialog(existing: existing, isBottomSheet: true),
            ],
          ),
        ),
      ),
    );
  }

  return showDialog<EventFormResult>(
    context: context,
    builder: (context) => _EventFormDialog(existing: existing),
  );
}

Future<ExpenseFormResult?> showExpenseFormDialog(
  BuildContext context, {
  ExpenseItem? existing,
  required List<ExpenseCategory> categories,
  List<String> paidToSuggestions = const [],
}) {
  final isMobile = MediaQuery.sizeOf(context).width < 600;
  if (isMobile) {
    return showModalBottomSheet<ExpenseFormResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _ExpenseFormDialog(
                existing: existing,
                categories: categories,
                paidToSuggestions: paidToSuggestions,
                isBottomSheet: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  return showDialog<ExpenseFormResult>(
    context: context,
    builder: (context) => _ExpenseFormDialog(
      existing: existing,
      categories: categories,
      paidToSuggestions: paidToSuggestions,
    ),
  );
}

Future<CategoryFormResult?> showCategoryFormDialog(
  BuildContext context, {
  ExpenseCategory? existing,
}) {
  final isMobile = MediaQuery.sizeOf(context).width < 600;
  if (isMobile) {
    return showModalBottomSheet<CategoryFormResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppTheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _CategoryFormDialog(
                existing: existing,
                isBottomSheet: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  return showDialog<CategoryFormResult>(
    context: context,
    builder: (context) => _CategoryFormDialog(existing: existing),
  );
}

Future<ExpenseCategory?> showDeleteCategoryDialog(
  BuildContext context, {
  required ExpenseCategory category,
  required int expenseCount,
  required List<ExpenseCategory> otherCategories,
}) {
  ExpenseCategory selectedReplacement = otherCategories.first;

  return showDialog<ExpenseCategory>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setDialogState) => AlertDialog(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.errorContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.delete_outline,
                color: AppTheme.overBudgetCrimson,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Excluir Categoria',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.onSurface,
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Tem certeza de que deseja excluir a categoria "${category.name}"?',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: AppTheme.onSurface,
                ),
              ),
              if (expenseCount > 0) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.unpaidAmberSurface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppTheme.unpaidAmber.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        color: AppTheme.unpaidAmber,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Esta categoria está associada a $expenseCount despesa(s). Selecione para qual categoria deseja movê-las:',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.unpaidAmberText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<ExpenseCategory>(
                  isExpanded: true,
                  initialValue: selectedReplacement,
                  decoration: const InputDecoration(
                    labelText: 'Transferir despesas para',
                  ),
                  items: otherCategories.map((c) {
                    return DropdownMenuItem(
                      value: c,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(c.icon, size: 16, color: c.color),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              c.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setDialogState(() => selectedReplacement = val);
                    }
                  },
                ),
              ] else ...[
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: AppTheme.primary,
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Nenhuma despesa está utilizando esta categoria no momento.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.secondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          OutlinedButton(
            onPressed: () => Navigator.of(context).pop(null),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppTheme.overBudgetCrimson,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(selectedReplacement),
            child: const Text('Excluir Categoria'),
          ),
        ],
      ),
    ),
  );
}

double? _parseCurrencyInput(String raw) {
  final cleaned = raw.trim().replaceAll(' ', '');
  if (cleaned.contains(',') && cleaned.contains('.')) {
    return double.tryParse(cleaned.replaceAll('.', '').replaceAll(',', '.'));
  }
  if (cleaned.contains(',')) {
    return double.tryParse(cleaned.replaceAll(',', '.'));
  }
  return double.tryParse(cleaned);
}

class _EventFormDialog extends StatefulWidget {
  const _EventFormDialog({this.existing, this.isBottomSheet = false});

  final PersonalEvent? existing;
  final bool isBottomSheet;

  @override
  State<_EventFormDialog> createState() => _EventFormDialogState();
}

class _EventFormDialogState extends State<_EventFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _budgetController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _budgetController = TextEditingController(
      text: widget.existing != null
          ? widget.existing!.budget.toStringAsFixed(2).replaceAll('.', ',')
          : '0,00',
    );
    _notesController =
        TextEditingController(text: widget.existing?.notes ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _budgetController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;

    return AlertDialog(
      title: Text(
        isEditing ? 'Editar Caderno de Despesas' : 'Criar Caderno de Despesas',
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Caderno',
                  hintText: 'ex.: Aniversário de 30 anos da Maya',
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Informe o nome do caderno de despesas'
                    : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _budgetController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Orçamento Previsto (R\$)',
                  hintText: '0,00',
                  helperText:
                      'Deixe R\$ 0,00 para desativar metas de orçamento',
                  prefixText: 'R\$ ',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return null;
                  final parsed = _parseCurrencyInput(value);
                  if (parsed == null || parsed < 0) {
                    return 'Informe um orçamento válido (R\$ 0 ou maior)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _notesController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Observações do Caderno',
                  hintText:
                      'ex.: Quantidade estimada de convidados, horários...',
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState?.validate() != true) return;
            Navigator.of(context).pop(
              EventFormResult(
                name: _nameController.text.trim(),
                budget: _parseCurrencyInput(_budgetController.text) ?? 0.0,
                notes: _notesController.text.trim(),
              ),
            );
          },
          child: Text(isEditing ? 'Salvar Alterações' : 'Criar Caderno'),
        ),
      ],
    );
  }
}

class _ExpenseFormDialog extends StatefulWidget {
  const _ExpenseFormDialog({
    this.existing,
    required this.categories,
    this.paidToSuggestions = const [],
    this.isBottomSheet = false,
  });

  final ExpenseItem? existing;
  final List<ExpenseCategory> categories;
  final List<String> paidToSuggestions;
  final bool isBottomSheet;

  @override
  State<_ExpenseFormDialog> createState() => _ExpenseFormDialogState();
}

class _ExpenseFormDialogState extends State<_ExpenseFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _amountController;
  late final TextEditingController _notesController;
  TextEditingController? _paidToFieldController;
  late ExpenseCategory _category;
  late DateTime _date;
  DateTime? _paymentDate;
  late bool _isPaid;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.existing?.title ?? '');
    _amountController = TextEditingController(
      text: widget.existing != null
          ? widget.existing!.amount.toStringAsFixed(2).replaceAll('.', ',')
          : '',
    );
    _notesController =
        TextEditingController(text: widget.existing?.notes ?? '');

    if (widget.existing != null) {
      _category = widget.categories.firstWhere(
        (c) => c.id == widget.existing!.category.id,
        orElse: () => widget.categories.isNotEmpty
            ? widget.categories.first
            : widget.existing!.category,
      );
    } else {
      _category = widget.categories.isNotEmpty
          ? widget.categories.first
          : ExpenseCategory.defaultCategories.first;
    }

    _date = widget.existing?.date ?? DateTime.now();
    _paymentDate = widget.existing?.paymentDate;
    _isPaid = widget.existing?.isPaid ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      locale: const Locale('pt', 'BR'),
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  Future<void> _pickPaymentDate() async {
    final picked = await showDatePicker(
      context: context,
      locale: const Locale('pt', 'BR'),
      initialDate: _paymentDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _paymentDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    final dateText = DateFormat.yMMMd('pt_BR').format(_date);
    final paymentDateText = _paymentDate != null
        ? DateFormat.yMMMd('pt_BR').format(_paymentDate!)
        : 'Não informada';

    return AlertDialog(
      title: Text(isEditing ? 'Editar Despesa' : 'Adicionar Despesa'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Descrição da Despesa',
                    hintText: 'ex.: Bolo de Aniversário e Doces',
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Informe a descrição da despesa'
                      : null,
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<ExpenseCategory>(
                        isExpanded: true,
                        initialValue: _category,
                        decoration:
                            const InputDecoration(labelText: 'Categoria'),
                        items: widget.categories
                            .map(
                              (cat) => DropdownMenuItem(
                                value: cat,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(cat.icon, size: 16, color: cat.color),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        cat.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _category = value);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFormField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Valor (R\$)',
                          prefixText: 'R\$ ',
                        ),
                        validator: (value) {
                          final parsed = _parseCurrencyInput(value ?? '');
                          if (parsed == null || parsed <= 0) {
                            return 'Informe um valor maior que 0';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _pickDate,
                        borderRadius: BorderRadius.circular(8),
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            labelText: 'Data do vencimento',
                            suffixIcon:
                                Icon(Icons.calendar_today_outlined, size: 16),
                          ),
                          child: Text(dateText),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: _pickPaymentDate,
                        borderRadius: BorderRadius.circular(8),
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Data do pagamento',
                            suffixIcon: _paymentDate != null
                                ? IconButton(
                                    tooltip: 'Limpar data do pagamento',
                                    icon: const Icon(Icons.close, size: 16),
                                    onPressed: () =>
                                        setState(() => _paymentDate = null),
                                  )
                                : const Icon(Icons.calendar_today_outlined,
                                    size: 16),
                          ),
                          child: Text(
                            paymentDateText,
                            style: TextStyle(
                              color: _paymentDate != null
                                  ? null
                                  : AppTheme.secondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Autocomplete<String>(
                  initialValue: TextEditingValue(
                    text: widget.existing?.paidTo ?? '',
                  ),
                  optionsBuilder: (textEditingValue) {
                    final query = textEditingValue.text.trim().toLowerCase();
                    if (query.isEmpty) {
                      return widget.paidToSuggestions;
                    }
                    return widget.paidToSuggestions.where(
                      (option) => option.toLowerCase().contains(query),
                    );
                  },
                  fieldViewBuilder: (
                    context,
                    textEditingController,
                    focusNode,
                    onFieldSubmitted,
                  ) {
                    _paidToFieldController = textEditingController;
                    return TextFormField(
                      controller: textEditingController,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: 'Pago a',
                        hintText: 'ex.: Mercado Central, João Silva...',
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Observações da despesa',
                    hintText:
                        'ex.: Parcelamento, número do boleto, detalhes...',
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppTheme.outlineVariant.withValues(alpha: 0.5)),
                  ),
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppTheme.primary,
                    title: const Text(
                      'Marcar como Pago',
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      _isPaid
                          ? 'Incluída no total já pago'
                          : 'Contabilizada no saldo pendente a pagar',
                      style: const TextStyle(
                          fontSize: 12, color: AppTheme.secondary),
                    ),
                    value: _isPaid,
                    onChanged: (value) => setState(() {
                      _isPaid = value;
                      if (value) {
                        _paymentDate ??= DateTime.now();
                      }
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState?.validate() != true) return;
            Navigator.of(context).pop(
              ExpenseFormResult(
                title: _titleController.text.trim(),
                amount: _parseCurrencyInput(_amountController.text)!,
                category: _category,
                date: _date,
                paymentDate: _paymentDate,
                isPaid: _isPaid,
                paidTo: (_paidToFieldController?.text ?? '').trim(),
                notes: _notesController.text.trim(),
              ),
            );
          },
          child: Text(isEditing ? 'Salvar Despesa' : 'Adicionar Despesa'),
        ),
      ],
    );
  }
}

class _CategoryFormDialog extends StatefulWidget {
  const _CategoryFormDialog({this.existing, this.isBottomSheet = false});

  final ExpenseCategory? existing;
  final bool isBottomSheet;

  @override
  State<_CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<_CategoryFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late IconData _selectedIcon;
  late Color _selectedColor;

  static const List<Color> _paletteColors = [
    Color(0xFF2563EB), // Blue
    Color(0xFFD97706), // Amber
    Color(0xFF7C3AED), // Purple
    Color(0xFF0D9488), // Teal
    Color(0xFFDB2777), // Pink
    Color(0xFF4F46E5), // Indigo
    Color(0xFF0284C7), // Sky
    Color(0xFF475569), // Slate
    Color(0xFF16A34A), // Green
    Color(0xFFEA580C), // Orange
    Color(0xFFE11D48), // Rose
    Color(0xFF0891B2), // Cyan
  ];

  static const List<IconData> _paletteIcons = [
    Icons.location_city_outlined,
    Icons.restaurant_outlined,
    Icons.celebration_outlined,
    Icons.music_note_outlined,
    Icons.card_giftcard_outlined,
    Icons.camera_alt_outlined,
    Icons.mail_outline,
    Icons.receipt_long_outlined,
    Icons.shopping_bag_outlined,
    Icons.sports_bar_outlined,
    Icons.cake_outlined,
    Icons.flight_outlined,
    Icons.hotel_outlined,
    Icons.local_shipping_outlined,
    Icons.palette_outlined,
    Icons.diamond_outlined,
    Icons.brush_outlined,
    Icons.coffee_outlined,
    Icons.pets_outlined,
    Icons.directions_car_outlined,
    Icons.videocam_outlined,
    Icons.local_florist_outlined,
    Icons.movie_outlined,
    Icons.star_outline,
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.existing?.name ?? '');
    _selectedIcon = widget.existing?.icon ?? Icons.receipt_long_outlined;
    _selectedColor = widget.existing?.color ?? const Color(0xFF2563EB);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;

    return AlertDialog(
      title: Text(isEditing ? 'Editar Categoria' : 'Nova Categoria de Despesa'),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Live preview badge
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: AppTheme.outlineVariant.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _selectedColor.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _selectedIcon,
                          color: _selectedColor,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Pré-visualização da Categoria',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.secondary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _nameController.text.trim().isEmpty
                                  ? 'Nome da Categoria'
                                  : _nameController.text.trim(),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameController,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    labelText: 'Nome da Categoria',
                    hintText:
                        'ex.: Transporte, Som & Iluminação, Lembrancinhas',
                  ),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Informe o nome da categoria'
                      : null,
                ),
                const SizedBox(height: 18),
                const Text(
                  'Cor Temática',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.inkSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _paletteColors.map((color) {
                    final isSelected =
                        _selectedColor.toARGB32() == color.toARGB32();
                    return InkWell(
                      onTap: () => setState(() => _selectedColor = color),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.inkPrimary
                                : Colors.transparent,
                            width: 2.5,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: color.withValues(alpha: 0.4),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  )
                                ]
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Ícone Representativo',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.inkSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _paletteIcons.map((icon) {
                    final isSelected =
                        _selectedIcon.codePoint == icon.codePoint;
                    return InkWell(
                      onTap: () => setState(() => _selectedIcon = icon),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _selectedColor.withValues(alpha: 0.15)
                              : AppTheme.canvas,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color:
                                isSelected ? _selectedColor : AppTheme.border,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Icon(
                          icon,
                          size: 20,
                          color: isSelected
                              ? _selectedColor
                              : AppTheme.inkSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            if (_formKey.currentState?.validate() != true) return;
            Navigator.of(context).pop(
              CategoryFormResult(
                name: _nameController.text.trim(),
                icon: _selectedIcon,
                color: _selectedColor,
              ),
            );
          },
          child: Text(isEditing ? 'Salvar Categoria' : 'Criar Categoria'),
        ),
      ],
    );
  }
}
