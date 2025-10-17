import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models.dart';
import '../api_client.dart';
import '../utils/glass_card.dart';

final apiProvider = Provider<ApiClient>((ref) => ApiClient());

class ReceiptDetailPage extends ConsumerStatefulWidget {
  final Receipt receipt;
  const ReceiptDetailPage({super.key, required this.receipt});
  @override
  ConsumerState<ReceiptDetailPage> createState() => _ReceiptDetailPageState();
}

class _ReceiptDetailPageState extends ConsumerState<ReceiptDetailPage> {
  late final TextEditingController storeCtl, dateCtl, totalCtl;
  String? category;
  static const cats = [
    'Utilities',
    'Food',
    'Groceries',
    'Transportation',
    'Health & Wellness',
    'Others'
  ];

  @override
  void initState() {
    super.initState();
    storeCtl = TextEditingController(text: widget.receipt.store ?? '');
    dateCtl = TextEditingController(text: widget.receipt.date ?? '');
    totalCtl = TextEditingController(
        text: widget.receipt.total?.toStringAsFixed(2) ?? '');
    category = widget.receipt.category ?? 'Others';
  }

  @override
  void dispose() {
    storeCtl.dispose();
    dateCtl.dispose();
    totalCtl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final api = ref.read(apiProvider);
    final t = double.tryParse(totalCtl.text);
    final ok = await api.updateReceipt(
      id: widget.receipt.id,
      store: storeCtl.text.isEmpty ? null : storeCtl.text,
      date: dateCtl.text.isEmpty ? null : dateCtl.text,
      total: t,
      category: category,
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(ok ? 'Saved' : 'Failed')));
      if (ok) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Receipt Detail',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF24243E), Color(0xFF16181E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        child: Center(
          child: GlassCard(
            radius: 24,
            padding: const EdgeInsets.symmetric(vertical: 38, horizontal: 27),
            boxShadow: [
              BoxShadow(
                color: colorScheme.secondary.withOpacity(0.14),
                blurRadius: 38,
                offset: Offset(0, 12),
              ),
            ],
            child: ListView(
              shrinkWrap: true,
              children: [
                _modernInput('Store', storeCtl, colorScheme),
                const SizedBox(height: 22),
                _modernInput('Date (YYYY-MM-DD)', dateCtl, colorScheme),
                const SizedBox(height: 22),
                _modernInput('Total (₱)', totalCtl, colorScheme,
                    keyboardType: TextInputType.number),
                const SizedBox(height: 22),
                DropdownButtonFormField<String>(
                  value: category,
                  items: cats
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) => setState(() => category = v),
                  style: const TextStyle(color: Colors.white),
                  dropdownColor: Colors.black87,
                  decoration: InputDecoration(
                    labelText: 'Category',
                    labelStyle: const TextStyle(color: Colors.white70),
                    enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(color: colorScheme.primary, width: 1.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15)),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.12),
                  ),
                ),
                const SizedBox(height: 30),
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    backgroundColor: colorScheme.primary,
                  ),
                  label: const Text('Save',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _modernInput(String label, TextEditingController ctl, ColorScheme cs,
      {TextInputType? keyboardType}) {
    return TextField(
      controller: ctl,
      keyboardType: keyboardType,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white70),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: cs.primary, width: 1.2),
          borderRadius: BorderRadius.circular(15),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        filled: true,
        fillColor: Colors.white.withOpacity(0.12),
      ),
    );
  }
}
