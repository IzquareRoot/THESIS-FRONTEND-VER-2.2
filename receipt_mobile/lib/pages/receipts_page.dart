import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'receipt_detail_page.dart';
import '../utils/glass_card.dart';

class ReceiptsPage extends ConsumerWidget {
  const ReceiptsPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recs = ref.watch(receiptsProvider);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Receipts',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              colors: [Color(0xFF24243E), Color(0xFF16181E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight),
        ),
        child: recs.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
              child:
                  Text('Error: $e', style: TextStyle(color: Colors.redAccent))),
          data: (list) {
            if (list.isEmpty)
              return Center(
                  child: Text('No receipts yet.',
                      style: TextStyle(color: Colors.white54, fontSize: 18)));
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final r = list[i];
                return GlassCard(
                  radius: 20,
                  padding:
                      const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .primary
                          .withOpacity(0.22),
                      child: Icon(Icons.receipt_long, color: Colors.white70),
                    ),
                    title: Text(r.store ?? 'Unknown',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 17)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        '${r.date ?? '—'} • ${r.category ?? '—'}',
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 13),
                      ),
                    ),
                    trailing: Text(
                      r.total != null ? '₱${r.total!.toStringAsFixed(2)}' : '—',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    onTap: () {
                      Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ReceiptDetailPage(receipt: r)))
                          .then((_) => ref.refresh(receiptsProvider));
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
