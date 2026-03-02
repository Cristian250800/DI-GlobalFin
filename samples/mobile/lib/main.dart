import 'package:flutter/material.dart';

void main() {
  runApp(const GlobalFinApp());
}

class GlobalFinApp extends StatelessWidget {
  const GlobalFinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GlobalFin Mobile',
      theme: ThemeData(
        primaryColor: const Color(0xFF0055A4),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: const Color(0xFFFFC107),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget body;
    switch (_selectedIndex) {
      case 0:
        body = const HomePage();
        break;
      case 1:
        body = const Center(child: Text('Cuentas'));
        break;
      case 2:
        body = const Center(child: Text('Transferir'));
        break;
      case 3:
        body = const Center(child: Text('Más'));
        break;
      default:
        body = const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(child: body),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: theme.primaryColor,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.credit_card),
            label: 'Cards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Payments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_support),
            label: 'Support',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: theme.primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          expandedHeight: 0,
          flexibleSpace: const SizedBox.shrink(),
          leadingWidth: 0,
          title: HeaderSection(),
        ),
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SizedBox(height: 12),
              BalanceCard(),
              SizedBox(height: 24),
              QuickActions(),
              SizedBox(height: 24),
              SpendingSummary(),
              SizedBox(height: 24),
              RecentTransactions(),
              SizedBox(height: 80),
            ],
          ),
        ),
      ],
    );
  }
}

class HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Welcome back,', style: TextStyle(fontSize: 12, color: Colors.grey)),
            Text('Hola, Alex', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ],
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {},
            ),
            const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCTbiXWRGsZUPGlq3QGsHFWKK36HQrcYR_yKe-E5KkrsEB4N1a6wSsYenuhnpTt6ps-JqvpqI05-mPBI1d1P79G0uUcSmSkBcAOWg7JRvfVtIi-zy9NV4VvEOm9xjTk2M4RS-vI-eDTggBuDGjS0YlEXMvfNA6qLe-QKke0Yjc_ERj0eO8CTz60nLf3BSweNABd16gQx-e8p4TK5zY1gDV8DOa6YzkYbzDx4rrISdU_4ozOjkwQtrLZhUVLQOeaer59oSTpWqe6CuA'),
            ),
          ],
        )
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6c2bee), Color(0xFF6c2bee).withOpacity(0.6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total Balance', style: TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 4),
          const Text('\$12,450.00', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(radius: 16, backgroundColor: Colors.white),
                  const SizedBox(width: 4),
                  CircleAvatar(radius: 16, backgroundColor: Colors.white54),
                  const SizedBox(width: 4),
                  CircleAvatar(radius: 16, backgroundColor: Colors.white60),
                  const SizedBox(width: 4),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.add, size: 16, color: Colors.white),
                  )
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {},
                icon: const Icon(Icons.send, size: 16),
                label: const Text('Send Money'),
              )
            ],
          )
        ],
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      {'icon': Icons.sync_alt, 'label': 'Transfer'},
      {'icon': Icons.receipt_long, 'label': 'Pay Bill'},
      {'icon': Icons.qr_code_scanner, 'label': 'QR Pay'},
      {'icon': Icons.more_horiz, 'label': 'More'},
    ];
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemBuilder: (context, index) {
          final act = actions[index];
          return Column(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(act['icon'] as IconData, color: Colors.purple, size: 24),
              ),
              const SizedBox(height: 4),
              Text(act['label'] as String, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemCount: actions.length,
      ),
    );
  }
}

class SpendingSummary extends StatelessWidget {
  const SpendingSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[800]?.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  value: 0.75,
                  strokeWidth: 6,
                  backgroundColor: Colors.grey[700],
                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('Spent', style: TextStyle(fontSize: 8, color: Colors.grey)),
                  Text('75%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold))
                ],
              )
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Weekly Spending', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text("You've spent \$1,240.50 this week. Keep it up!", style: TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    final txs = [
      {'name': 'Apple Store', 'time': '2 hours ago', 'amount': '-\$199.00', 'icon': Icons.shopping_bag, 'color': Colors.orange},
      {'name': 'Starbucks Coffee', 'time': 'Yesterday', 'amount': '-\$12.40', 'icon': Icons.restaurant, 'color': Colors.green},
      {'name': 'Monthly Salary', 'time': '2 days ago', 'amount': '+\$4,200.00', 'icon': Icons.payments, 'color': Colors.blue},
    ];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Transactions', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              TextButton(onPressed: () {}, style: TextButton.styleFrom(foregroundColor: Theme.of(context).primaryColor), child: const Text('See All'))
            ],
          ),
          const SizedBox(height: 8),
          ...txs.map((tx) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: (tx['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(tx['icon'] as IconData, color: tx['color'] as Color),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tx['name'] as String, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                          Text(tx['time'] as String, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                        ],
                      )
                    ],
                  ),
                  Text(tx['amount'] as String, style: TextStyle(color: tx['amount'].toString().startsWith('-') ? Colors.white : Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}