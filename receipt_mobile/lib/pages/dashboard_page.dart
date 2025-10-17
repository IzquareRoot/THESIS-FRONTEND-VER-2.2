import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers.dart';
import 'package:fl_chart/fl_chart.dart';
import '../neon_glass_widget.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(summaryProvider);
    final byCat = ref.watch(byCategoryProvider);

    // Diri na part dapat i-change ang username to dynamic
    // once may auth na implemented
    // For demo purposes lang ni siya
    // final user = ref.watch(userProvider);
    final username = "julianepuersas@gmail.com";

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Row(
          children: [
            neonCategoryIcon(Icons.receipt_long, Colors.blueAccent),
            const SizedBox(width: 16),
            const Text('Spendle',
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 26,
                    color: Colors.white)),
          ],
        ),
        actions: [
          // Notifications
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined,
                color: Colors.cyanAccent),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(18))),
                backgroundColor: Colors.grey[900],
                builder: (_) => ListView(
                  shrinkWrap: true,
                  children: const [
                    ListTile(
                      leading:
                          Icon(Icons.notifications, color: Colors.cyanAccent),
                      title: Text('Notifications',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                    Divider(color: Colors.white24),
                    ListTile(
                      leading:
                          Icon(Icons.receipt_long, color: Colors.blueAccent),
                      title: Text('Welcome to Spendle!',
                          style: TextStyle(color: Colors.white)),
                      subtitle: Text('Enjoy tracking your receipts.',
                          style: TextStyle(color: Colors.white54)),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(width: 9),

          // USER ICON/SETTINGS
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(18))),
                backgroundColor: Colors.grey[900],
                builder: (_) => StatefulBuilder(builder: (ctx, setSheetState) {
                  bool isDark = Theme.of(context).brightness == Brightness.dark;
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.purpleAccent,
                          radius: 32,
                          child: const Icon(Icons.person,
                              color: Colors.white, size: 38),
                        ),
                        const SizedBox(height: 15),
                        Text(username,
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w700)),
                        const Divider(height: 32),
                        SwitchListTile(
                          activeColor: Colors.cyan,
                          value: isDark,
                          title: const Text('Dark Mode',
                              style: TextStyle(color: Colors.white)),
                          onChanged: (v) {
                            setSheetState(() => isDark = v);
                            // TODO: connect to your theme provider/state
                          },
                        ),
                        ListTile(
                          leading:
                              const Icon(Icons.logout, color: Colors.redAccent),
                          title: const Text('Logout',
                              style: TextStyle(color: Colors.white)),
                          onTap: () {
                            Navigator.of(ctx).pop();
                            // TODO: hook into your logout/auth logic!
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Logged out! (demo)')));
                          },
                        ),
                      ],
                    ),
                  );
                }),
              );
            },
            child: neonCategoryIcon(Icons.person, Colors.purpleAccent),
          ),
          const SizedBox(width: 14),
        ],
      ),
      floatingActionButton: neonFab(context, () {}),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF24243E), Color(0xFF16181E)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 22),
            children: [
              // Stat Cards Row
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _statGlass(
                        context,
                        Icons.account_balance_wallet,
                        "Total Spend",
                        summary.asData?.value.totalSpend ?? 0,
                        Colors.cyanAccent),
                    const SizedBox(width: 18),
                    _statGlass(
                        context,
                        Icons.receipt_long,
                        "Receipts",
                        summary.asData?.value.totalReceipts ?? 0,
                        Colors.pinkAccent),
                    const SizedBox(width: 18),
                    _statGlass(
                        context,
                        Icons.trending_up,
                        "MTD Spend",
                        summary.asData?.value.monthToDateSpend ?? 0,
                        Colors.purpleAccent),
                    const SizedBox(width: 18),
                    _statGlass(
                        context,
                        Icons.category,
                        "Top Category",
                        summary.asData?.value.topCategory ?? "—",
                        Colors.amberAccent),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              // Header row for bar chart
              Row(
                children: [
                  Text('Spending by Category',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                  const Spacer(),
                  NeonGlassCard(
                    radius: 18,
                    padding:
                        const EdgeInsets.symmetric(vertical: 7, horizontal: 17),
                    child: Row(children: [
                      Icon(Icons.sync, size: 18, color: Colors.cyanAccent),
                      const SizedBox(width: 7),
                      const Text("Live",
                          style:
                              TextStyle(color: Colors.white70, fontSize: 13)),
                    ]),
                  ),
                ],
              ),
              const SizedBox(height: 23),
              NeonGlassCard(
                radius: 24,
                padding: const EdgeInsets.all(14),
                child: SizedBox(
                  height: 220,
                  child: byCat.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (e, _) => Text('Error: $e',
                        style: const TextStyle(color: Colors.redAccent)),
                    data: (rows) {
                      if (rows.isEmpty) {
                        return const Center(
                          child: Text('No data yet.',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 18)),
                        );
                      }
                      final barColors = neonBarColors;
                      final bars = rows
                          .asMap()
                          .entries
                          .map((entry) => BarChartGroupData(
                                x: entry.key,
                                barRods: [
                                  BarChartRodData(
                                    toY: (entry.value['total'] as num)
                                        .toDouble(),
                                    width: 18,
                                    color:
                                        barColors[entry.key % barColors.length],
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ],
                              ))
                          .toList();
                      final labels = rows
                          .map((r) => (r['category'] ?? 'Unknown') as String)
                          .toList();
                      return BarChart(
                        BarChartData(
                          backgroundColor: Colors.transparent,
                          barGroups: bars,
                          borderData: FlBorderData(show: false),
                          gridData: FlGridData(
                            show: true,
                            getDrawingHorizontalLine: (_) =>
                                FlLine(color: Colors.white10, strokeWidth: 1),
                          ),
                          titlesData: FlTitlesData(
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                  showTitles: true, reservedSize: 28),
                            ),
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  final i = value.toInt();
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 7),
                                    child: Text(
                                      i >= 0 && i < labels.length
                                          ? labels[i]
                                          : '',
                                      style: const TextStyle(
                                          fontSize: 12, color: Colors.white70),
                                    ),
                                  );
                                },
                              ),
                            ),
                            rightTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false)),
                            topTitles: AxisTitles(
                                sideTitles: SideTitles(showTitles: false)),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statGlass(BuildContext context, IconData icon, String title,
      dynamic value, Color glowColor) {
    return NeonGlassCard(
      radius: 24,
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 29),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          neonCategoryIcon(icon, glowColor),
          const SizedBox(height: 13),
          Text(title,
              style: const TextStyle(
                  color: Colors.white70,
                  fontWeight: FontWeight.w600,
                  fontSize: 16)),
          const SizedBox(height: 9),
          Text(
            value is String ? value : '₱${value.toStringAsFixed(2)}',
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 28, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
