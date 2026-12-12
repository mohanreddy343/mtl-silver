import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(const AdminApp());

const kPrimary = Color(0xFF4F46E5);
const kSidebar = Color(0xFF1E1B4B);

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Shop Admin',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: kPrimary,
      scaffoldBackgroundColor: const Color(0xFFF5F6FA),
    ),
    home: const LoginPage(),
  );
}

// ---------------------------------------------------------------- MOCK DATA
// Replace these lists with API / Firebase / Supabase calls later.
typedef Rec = Map<String, String>;

final List<Rec> products = [
  {'Name': 'Wireless Headphones', 'Category': 'Electronics', 'Price': '59.99', 'Stock': '42'},
  {'Name': 'Running Shoes', 'Category': 'Fashion', 'Price': '79.00', 'Stock': '8'},
  {'Name': 'Coffee Maker', 'Category': 'Home', 'Price': '49.50', 'Stock': '25'},
  {'Name': 'Smart Watch', 'Category': 'Electronics', 'Price': '129.00', 'Stock': '5'},
];
final List<Rec> categories = [
  {'Name': 'Electronics', 'Products': '2', 'Status': 'Active'},
  {'Name': 'Fashion', 'Products': '1', 'Status': 'Active'},
  {'Name': 'Home', 'Products': '1', 'Status': 'Hidden'},
];
final List<Rec> orders = [
  {'Order ID': '#1001', 'Customer': 'Ali Hassan', 'Date': '2026-12-10', 'Total': '109.98', 'Status': 'Delivered'},
  {'Order ID': '#1002', 'Customer': 'Sara Ahmed', 'Date': '2026-12-11', 'Total': '79.00', 'Status': 'Shipped'},
  {'Order ID': '#1003', 'Customer': 'Omar Khalid', 'Date': '2026-12-12', 'Total': '129.00', 'Status': 'Pending'},
];
final List<Rec> customers = [
  {'Name': 'Ali Hassan', 'Email': 'ali@mail.com', 'Phone': '+965 5000 1111', 'Orders': '4'},
  {'Name': 'Sara Ahmed', 'Email': 'sara@mail.com', 'Phone': '+965 5000 2222', 'Orders': '2'},
  {'Name': 'Omar Khalid', 'Email': 'omar@mail.com', 'Phone': '+965 5000 3333', 'Orders': '1'},
];
final List<Rec> inventory = [
  {'Product': 'Wireless Headphones', 'Stock': '42', 'Reorder Level': '10'},
  {'Product': 'Running Shoes', 'Stock': '8', 'Reorder Level': '10'},
  {'Product': 'Coffee Maker', 'Stock': '25', 'Reorder Level': '10'},
  {'Product': 'Smart Watch', 'Stock': '5', 'Reorder Level': '10'},
];
final List<Rec> offers = [
  {'Code': 'WELCOME10', 'Discount': '10%', 'Valid Until': '2027-01-31', 'Status': 'Active'},
  {'Code': 'WINTER25', 'Discount': '25%', 'Valid Until': '2026-12-31', 'Status': 'Active'},
  {'Code': 'FLASH5', 'Discount': '5 USD', 'Valid Until': '2026-11-30', 'Status': 'Expired'},
];

// -------------------------------------------------------------------- LOGIN
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [kSidebar, kPrimary], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: SizedBox(
                width: 360,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.admin_panel_settings, size: 56, color: kPrimary),
                  const SizedBox(height: 8),
                  const Text('Admin Login', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const Text('Sign in to manage your store', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 24),
                  const TextField(decoration: InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined), border: OutlineInputBorder())),
                  const SizedBox(height: 14),
                  const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline), border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    // Mock login: accepts anything. Add real auth later.
                    child: FilledButton(
                      onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Shell())),
                      child: const Text('Sign In'),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

// -------------------------------------------------------------------- SHELL
class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  static const items = <(String, IconData)>[
    ('Dashboard', Icons.dashboard_outlined),
    ('Products', Icons.inventory_2_outlined),
    ('Categories', Icons.category_outlined),
    ('Orders', Icons.shopping_cart_outlined),
    ('Customers', Icons.people_outline),
    ('Inventory', Icons.warehouse_outlined),
    ('Offers & Discounts', Icons.local_offer_outlined),
    ('Reports', Icons.bar_chart),
    ('Settings', Icons.settings_outlined),
  ];
  int i = 0;

  Widget page() => switch (i) {
    0 => const DashboardPage(),
    1 => CrudPage(key: const ValueKey('p'), title: 'Products', cols: const ['Name', 'Category', 'Price', 'Stock'], data: products),
    2 => CrudPage(key: const ValueKey('c'), title: 'Categories', cols: const ['Name', 'Products', 'Status'], data: categories),
    3 => CrudPage(key: const ValueKey('o'), title: 'Orders', cols: const ['Order ID', 'Customer', 'Date', 'Total', 'Status'], data: orders, canAdd: false),
    4 => CrudPage(key: const ValueKey('u'), title: 'Customers', cols: const ['Name', 'Email', 'Phone', 'Orders'], data: customers),
    5 => CrudPage(key: const ValueKey('i'), title: 'Inventory', cols: const ['Product', 'Stock', 'Reorder Level'], data: inventory, canAdd: false),
    6 => CrudPage(key: const ValueKey('d'), title: 'Offers & Discounts', cols: const ['Code', 'Discount', 'Valid Until', 'Status'], data: offers),
    7 => const ReportsPage(),
    _ => const SettingsPage(),
  };

  Widget sidebar(bool drawer) => Container(
    width: 250,
    color: kSidebar,
    child: SafeArea(
      child: Column(children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Text('ShopAdmin', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: ListView(children: [
            for (var k = 0; k < items.length; k++)
              ListTile(
                selected: k == i,
                selectedTileColor: Colors.white12,
                selectedColor: Colors.white,
                iconColor: Colors.white60,
                textColor: Colors.white60,
                leading: Icon(items[k].$2),
                title: Text(items[k].$1),
                onTap: () {
                  setState(() => i = k);
                  if (drawer) Navigator.pop(context);
                },
              ),
          ]),
        ),
        ListTile(
          iconColor: Colors.white60,
          textColor: Colors.white60,
          leading: const Icon(Icons.logout),
          title: const Text('Logout'),
          onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())),
        ),
      ]),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width >= 900;
    return Scaffold(
      appBar: wide ? null : AppBar(title: Text(items[i].$1)),
      drawer: wide ? null : Drawer(child: sidebar(true)),
      body: Row(children: [
        if (wide) sidebar(false),
        Expanded(child: page()),
      ]),
    );
  }
}

// ---------------------------------------------------------------- DASHBOARD
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Dashboard', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      const Wrap(spacing: 16, runSpacing: 16, children: [
        StatCard('Total Sales', '\$48,250', Icons.attach_money, Colors.green),
        StatCard('Orders', '1,284', Icons.shopping_bag, Colors.blue),
        StatCard('Customers', '842', Icons.people, Colors.orange),
        StatCard('Products', '156', Icons.inventory_2, Colors.purple),
      ]),
      const SizedBox(height: 16),
      const ChartCard('Sales Overview', bar: false),
      const SizedBox(height: 16),
      const ChartCard('Orders per Month', bar: true),
    ]),
  );
}

class StatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color color;
  const StatCard(this.label, this.value, this.icon, this.color, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 250,
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          CircleAvatar(radius: 24, backgroundColor: color.withOpacity(.12), child: Icon(icon, color: color)),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: const TextStyle(color: Colors.grey)),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ]),
        ]),
      ),
    ),
  );
}

class ChartCard extends StatelessWidget {
  final String title;
  final bool bar;
  const ChartCard(this.title, {required this.bar, super.key});
  static const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'];
  static const vals = [12.0, 18.0, 15.0, 22.0, 30.0, 27.0, 35.0];

  @override
  Widget build(BuildContext context) {
    final titles = FlTitlesData(
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          interval: 1,
          getTitlesWidget: (v, m) => Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(months[v.toInt() % months.length], style: const TextStyle(fontSize: 11)),
          ),
        ),
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 16),
          SizedBox(
            height: 240,
            child: bar
                ? BarChart(BarChartData(
              titlesData: titles,
              borderData: FlBorderData(show: false),
              barGroups: [
                for (var k = 0; k < vals.length; k++)
                  BarChartGroupData(x: k, barRods: [BarChartRodData(toY: vals[k], color: kPrimary, width: 18)]),
              ],
            ))
                : LineChart(LineChartData(
              titlesData: titles,
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [for (var k = 0; k < vals.length; k++) FlSpot(k.toDouble(), vals[k])],
                  isCurved: true,
                  color: kPrimary,
                  barWidth: 3,
                  belowBarData: BarAreaData(show: true, color: kPrimary.withOpacity(.1)),
                ),
              ],
            )),
          ),
        ]),
      ),
    );
  }
}

// ------------------------------------------- REUSABLE TABLE PAGE (CRUD)
// Used by Products, Categories, Orders, Customers, Inventory, Offers.
class CrudPage extends StatefulWidget {
  final String title;
  final List<String> cols;
  final List<Rec> data;
  final bool canAdd;
  const CrudPage({super.key, required this.title, required this.cols, required this.data, this.canAdd = true});
  @override
  State<CrudPage> createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  String q = '';

  void edit(Rec? row) {
    final ctrls = {for (final c in widget.cols) c: TextEditingController(text: row?[c] ?? '')};
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(row == null ? 'Add ${widget.title}' : 'Edit ${widget.title}'),
        content: SizedBox(
          width: 400,
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              for (final c in widget.cols)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(controller: ctrls[c], decoration: InputDecoration(labelText: c, border: const OutlineInputBorder())),
                ),
            ]),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final m = {for (final c in widget.cols) c: ctrls[c]!.text};
              setState(() {
                if (row == null) {
                  widget.data.add(m);
                } else {
                  row
                    ..clear()
                    ..addAll(m);
                }
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void confirmDelete(Rec r) => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Delete this item?'),
      content: const Text('This action cannot be undone.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            setState(() => widget.data.remove(r));
            Navigator.pop(context);
          },
          child: const Text('Delete'),
        ),
      ],
    ),
  );

  Widget cell(String c, String v) {
    if (c == 'Stock' && (int.tryParse(v) ?? 99) < 10) {
      return Text(v, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold));
    }
    if (c == 'Status') {
      final good = ['Active', 'Delivered', 'Shipped'].contains(v);
      final color = good ? Colors.green : (v == 'Pending' ? Colors.orange : Colors.grey);
      return Chip(label: Text(v, style: TextStyle(color: color, fontSize: 12)), backgroundColor: color.withOpacity(.12), side: BorderSide.none, visualDensity: VisualDensity.compact);
    }
    return Text(v);
  }

  @override
  Widget build(BuildContext context) {
    final rows = widget.data.where((r) => r.values.any((v) => v.toLowerCase().contains(q.toLowerCase()))).toList();
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(widget.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
          SizedBox(
            width: 220,
            child: TextField(
              decoration: const InputDecoration(hintText: 'Search...', prefixIcon: Icon(Icons.search), isDense: true, border: OutlineInputBorder()),
              onChanged: (v) => setState(() => q = v),
            ),
          ),
          if (widget.canAdd) ...[
            const SizedBox(width: 12),
            FilledButton.icon(onPressed: () => edit(null), icon: const Icon(Icons.add), label: const Text('Add')),
          ],
        ]),
        const SizedBox(height: 16),
        Expanded(
          child: Card(
            child: SizedBox(
              width: double.infinity,
              child: SingleChildScrollView(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: [for (final c in widget.cols) DataColumn(label: Text(c)), const DataColumn(label: Text('Actions'))],
                    rows: [
                      for (final r in rows)
                        DataRow(cells: [
                          for (final c in widget.cols) DataCell(cell(c, r[c] ?? '')),
                          DataCell(Row(children: [
                            IconButton(icon: const Icon(Icons.edit_outlined, size: 20), onPressed: () => edit(r)),
                            IconButton(icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red), onPressed: () => confirmDelete(r)),
                          ])),
                        ]),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ------------------------------------------------------------------ REPORTS
class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Expanded(child: Text('Reports', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export coming soon'))),
          icon: const Icon(Icons.download),
          label: const Text('Export'),
        ),
      ]),
      const SizedBox(height: 16),
      const Wrap(spacing: 16, runSpacing: 16, children: [
        StatCard('Revenue (Month)', '\$12,480', Icons.trending_up, Colors.green),
        StatCard('Avg. Order Value', '\$67.40', Icons.receipt_long, Colors.blue),
        StatCard('Refunds', '\$320', Icons.undo, Colors.red),
      ]),
      const SizedBox(height: 16),
      const ChartCard('Monthly Sales Report', bar: true),
      const SizedBox(height: 16),
      const ChartCard('Business Growth', bar: false),
    ]),
  );
}

// ----------------------------------------------------------------- SETTINGS
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notify = true, lowStock = true;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Settings', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              const CircleAvatar(radius: 40, backgroundColor: kPrimary, child: Icon(Icons.person, size: 40, color: Colors.white)),
              const SizedBox(height: 20),
              TextFormField(initialValue: 'Admin User', decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder())),
              const SizedBox(height: 14),
              TextFormField(initialValue: 'admin@shop.com', decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder())),
              const SizedBox(height: 14),
              TextFormField(obscureText: true, decoration: const InputDecoration(labelText: 'New Password', border: OutlineInputBorder())),
              SwitchListTile(title: const Text('Order notifications'), value: notify, onChanged: (v) => setState(() => notify = v)),
              SwitchListTile(title: const Text('Low stock alerts'), value: lowStock, onChanged: (v) => setState(() => lowStock = v)),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: FilledButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved'))),
                  child: const Text('Save Changes'),
                ),
              ),
            ]),
          ),
        ),
      ),
    ]),
  );
}