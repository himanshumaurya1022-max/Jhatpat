import 'dart:async';
import 'package:flutter/material.dart';

const purple = Color(0xFF5A1178);

void main() => runApp(const JhatPatApp());

class JhatPatApp extends StatelessWidget {
  const JhatPatApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'JhatPat',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: purple, useMaterial3: true),
        home: const Shell(),
      );
}

class Food {
  const Food(this.name, this.price);
  final String name;
  final int price; // उदाहरण रेट
}

const menu = [
  Food('वेज बिरयानी', 120),
  Food('पिज़्ज़ा', 150),
  Food('बर्गर', 60),
  Food('मोमोज़', 50),
  Food('चाउमीन', 70),
  Food('समोसा (2 पीस)', 30),
  Food('जलेबी 250g', 60),
];

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;
  bool shopSwitch = true;
  final cart = <Food, int>{};
  Timer? clock;

  // सुबह 9 से रात 9 बजे तक, और दुकान का बटन चालू हो
  bool get isOpen {
    final hour = DateTime.now().hour;
    return shopSwitch && hour >= 9 && hour < 21;
  }

  int get total =>
      cart.entries.fold(0, (sum, e) => sum + e.key.price * e.value);

  @override
  void initState() {
    super.initState();
    // समय बदलने पर स्क्रीन अपने आप ताज़ा हो
    clock = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  @override
  void dispose() {
    clock?.cancel();
    super.dispose();
  }

  void say(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  void placeOrder() {
    if (!isOpen) {
      say('रेस्टोरेंट अभी बंद है');
      return;
    }
    setState(cart.clear);
    say('ऑर्डर हो गया (टेस्ट), पेमेंट: कैश ऑन डिलीवरी');
  }

  Widget banner() => Card(
        color: isOpen ? Colors.green.shade100 : Colors.red.shade100,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            isOpen
                ? 'रेस्टोरेंट खुला है'
                : 'रेस्टोरेंट बंद है (समय: सुबह 9 से रात 9)',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      );

  Widget home() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('हर ज़रूरत, घर तक',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          banner(),
          Card(
            child: ListTile(
              leading: const Icon(Icons.restaurant, color: purple),
              title: const Text('खाना-मिठाई'),
              onTap: () => setState(() => tab = 1),
            ),
          ),
          for (final name in ['किराना-सब्ज़ी', 'घर की सेवा', 'सैलून'])
            Card(
              child: ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(name),
                subtitle: const Text('जल्द आ रहा है'),
              ),
            ),
        ],
      );

  Widget food() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          banner(),
          for (final f in menu)
            Card(
              child: ListTile(
                title: Text(f.name),
                subtitle: Text('₹${f.price}'),
                trailing: FilledButton(
                  onPressed: isOpen
                      ? () => setState(() => cart[f] = (cart[f] ?? 0) + 1)
                      : null,
                  child: const Text('जोड़ें'),
                ),
              ),
            ),
        ],
      );

  Widget cartPage() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (cart.isEmpty) const Text('कार्ट खाली है'),
          for (final e in cart.entries.toList())
            ListTile(
              title: Text('${e.key.name} × ${e.value}'),
              subtitle: Text('₹${e.key.price * e.value}'),
              trailing: IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                tooltip: 'एक हटाएँ',
                onPressed: () => setState(() {
                  if (e.value > 1) {
                    cart[e.key] = e.value - 1;
                  } else {
                    cart.remove(e.key);
                  }
                }),
              ),
            ),
          if (cart.isNotEmpty) ...[
            Text('कुल: ₹$total',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: isOpen ? placeOrder : null,
              child: const Text('कैश ऑन डिलीवरी से ऑर्डर करें'),
            ),
          ],
        ],
      );

  Widget shop() => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          banner(),
          SwitchListTile(
            title: const Text('रेस्टोरेंट चालू रखें'),
            value: shopSwitch,
            onChanged: (v) => setState(() => shopSwitch = v),
          ),
        ],
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('झटपट'),
          backgroundColor: purple,
          foregroundColor: Colors.white,
        ),
        body: [home, food, cartPage, shop][tab](),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home), label: 'होम'),
            NavigationDestination(icon: Icon(Icons.restaurant), label: 'खाना'),
            NavigationDestination(
                icon: Icon(Icons.shopping_cart), label: 'कार्ट'),
            NavigationDestination(icon: Icon(Icons.store), label: 'दुकानदार'),
          ],
        ),
      );
}
