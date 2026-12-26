import 'package:flutter/material.dart';

void main() => runApp(const JhatPatApp());

const purple = Color(0xFF35106F);
const deepPurple = Color(0xFF210747);
const orange = Color(0xFFFF8A18);
const pink = Color(0xFFE92778);
const ink = Color(0xFF211A2B);
const muted = Color(0xFF817A8A);

class JhatPatApp extends StatelessWidget {
  const JhatPatApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'JhatPat',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFFAF9FC),
          colorScheme: ColorScheme.fromSeed(seedColor: purple, primary: purple),
          fontFamily: 'Roboto',
        ),
        home: const MainShell(),
      );
}

class StoreItem {
  final String name, detail, emoji, section;
  final int price;
  const StoreItem(this.name, this.detail, this.emoji, this.price, this.section);
}

const products = <StoreItem>[
  StoreItem('Paneer Butter Masala', 'Creamy • Serves 1', '🍛', 189, 'Food'),
  StoreItem('Veg Burger', 'Cheesy & crispy', '🍔', 99, 'Food'),
  StoreItem('Margherita Pizza', 'Classic cheese pizza', '🍕', 199, 'Food'),
  StoreItem('Gulab Jamun', '2 pieces • Fresh', '🍮', 59, 'Mithai'),
  StoreItem('Motichoor Laddu', '4 pieces • Desi ghee', '🟠', 120, 'Mithai'),
  StoreItem('Fresh Tomatoes', '500 g • Farm fresh', '🍅', 30, 'Grocery'),
  StoreItem('Banana', '6 pieces • Fresh', '🍌', 45, 'Grocery'),
  StoreItem('Potato', '1 kg • Fresh', '🥔', 35, 'Grocery'),
];

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int tab = 0;
  final Map<String, int> cart = {};
  int get cartCount => cart.values.fold(0, (a, b) => a + b);
  int get total => products.fold(0, (sum, p) => sum + p.price * (cart[p.name] ?? 0));

  void add(StoreItem item) => setState(() => cart[item.name] = (cart[item.name] ?? 0) + 1);
  void remove(StoreItem item) => setState(() {
        final count = cart[item.name] ?? 0;
        if (count <= 1) { cart.remove(item.name); } else { cart[item.name] = count - 1; }
      });

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onCategory: (s) => setState(() => tab = s == 'Services' || s == 'Salon' ? 2 : 1), onAdd: add, cart: cart, onCart: () => setState(() => tab = 3)),
      ShopPage(cart: cart, onAdd: add, onRemove: remove),
      const ServicesPage(),
      CartPage(cart: cart, total: total, onAdd: (name) { final p = products.firstWhere((x) => x.name == name); add(p); }, onRemove: (name) { final p = products.firstWhere((x) => x.name == name); remove(p); }),
      const ProfilePage(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEDE5FA),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          const NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), selectedIcon: Icon(Icons.shopping_bag), label: 'Shop'),
          const NavigationDestination(icon: Icon(Icons.handyman_outlined), selectedIcon: Icon(Icons.handyman), label: 'Services'),
          NavigationDestination(icon: Badge(isLabelVisible: cartCount > 0, label: Text('$cartCount'), child: const Icon(Icons.shopping_cart_outlined)), selectedIcon: const Icon(Icons.shopping_cart), label: 'Cart'),
          const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 46});
  @override
  Widget build(BuildContext context) => ClipRRect(borderRadius: BorderRadius.circular(size * .22), child: Image.asset('assets/jhatpat_logo.png', width: size, height: size, fit: BoxFit.cover));
}

class HomePage extends StatelessWidget {
  final ValueChanged<String> onCategory;
  final ValueChanged<StoreItem> onAdd;
  final Map<String, int> cart;
  final VoidCallback onCart;
  const HomePage({super.key, required this.onCategory, required this.onAdd, required this.cart, required this.onCart});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(18, 12, 18, 24), children: [
    Row(children: [const BrandMark(size: 52), const SizedBox(width: 11), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Delivering to', style: TextStyle(color: muted, fontSize: 12)), Row(children: [Text('Your location', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ink)), Icon(Icons.keyboard_arrow_down, color: purple)])])), IconButton(onPressed: onCart, icon: const Icon(Icons.shopping_bag_outlined, color: purple, size: 27))]),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [deepPurple, purple, Color(0xFF6C1B9A)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(24)), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Sab kuch,\nJhatPat!', style: TextStyle(color: Colors.white, fontSize: 27, height: 1.12, fontWeight: FontWeight.w900)), const SizedBox(height: 8), const Text('Food, groceries & services at your door.', style: TextStyle(color: Colors.white70, fontSize: 12)), const SizedBox(height: 15), FilledButton(onPressed: () => onCategory('Food'), style: FilledButton.styleFrom(backgroundColor: orange, foregroundColor: deepPurple), child: const Text('Explore now'))])), const Text('🛍️', style: TextStyle(fontSize: 76))])),
    const SizedBox(height: 23),
    const SectionTitle('What do you need today?', 'Explore categories'),
    const SizedBox(height: 13),
    GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 1.02, children: [
      CategoryTile('Food', '🍔', const Color(0xFFFFF0E6), () => onCategory('Food')),
      CategoryTile('Mithai', '🍬', const Color(0xFFFFEAF1), () => onCategory('Mithai')),
      CategoryTile('Grocery', '🛒', const Color(0xFFEAF7EC), () => onCategory('Grocery')),
      CategoryTile('Sabzi', '🥦', const Color(0xFFEAF7EC), () => onCategory('Grocery')),
      CategoryTile('Services', '🛠️', const Color(0xFFEEE9FA), () => onCategory('Services')),
      CategoryTile('Salon', '💇', const Color(0xFFFFEAF1), () => onCategory('Salon')),
    ]),
    const SizedBox(height: 23),
    const SectionTitle('Popular near you', 'Customer favourites'),
    const SizedBox(height: 10),
    ...products.take(4).map((p) => ProductTile(item: p, count: cart[p.name] ?? 0, onAdd: () => onAdd(p))),
  ]);
}

class SectionTitle extends StatelessWidget {
  final String title, subtitle;
  const SectionTitle(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: ink)), const SizedBox(height: 2), Text(subtitle, style: const TextStyle(color: muted, fontSize: 12))]);
}

class CategoryTile extends StatelessWidget {
  final String name, emoji; final Color color; final VoidCallback onTap;
  const CategoryTile(this.name, this.emoji, this.color, this.onTap, {super.key});
  @override
  Widget build(BuildContext context) => Material(color: Colors.white, borderRadius: BorderRadius.circular(18), child: InkWell(borderRadius: BorderRadius.circular(18), onTap: onTap, child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFF0EDF3))), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 48, height: 48, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(15)), alignment: Alignment.center, child: Text(emoji, style: const TextStyle(fontSize: 27))), const SizedBox(height: 8), Text(name, style: const TextStyle(fontWeight: FontWeight.w800, color: ink, fontSize: 12))]))));
}

class ShopPage extends StatefulWidget {
  final Map<String, int> cart; final ValueChanged<StoreItem> onAdd; final ValueChanged<StoreItem> onRemove;
  const ShopPage({super.key, required this.cart, required this.onAdd, required this.onRemove});
  @override State<ShopPage> createState() => _ShopPageState();
}
class _ShopPageState extends State<ShopPage> {
  String category = 'All';
  @override Widget build(BuildContext context) {
    final list = products.where((p) => category == 'All' || p.section == category).toList();
    return ListView(padding: const EdgeInsets.all(18), children: [const SectionTitle('Shop', 'Fresh picks, tasty bites and daily needs'), const SizedBox(height: 16), Container(padding: const EdgeInsets.symmetric(horizontal: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFEDE9F1))), child: const TextField(decoration: InputDecoration(icon: Icon(Icons.search), hintText: 'Search food, mithai, grocery...', border: InputBorder.none))), const SizedBox(height: 15), SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(children: ['All', 'Food', 'Mithai', 'Grocery'].map((c) => Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c), selectedColor: const Color(0xFFE9DDF9)))).toList())), const SizedBox(height: 12), ...list.map((p) => ProductTile(item: p, count: widget.cart[p.name] ?? 0, onAdd: () => widget.onAdd(p), onRemove: () => widget.onRemove(p))) ]);
  }
}

class ProductTile extends StatelessWidget {
  final StoreItem item; final int count; final VoidCallback onAdd; final VoidCallback? onRemove;
  const ProductTile({super.key, required this.item, required this.count, required this.onAdd, this.onRemove});
  @override Widget build(BuildContext context) => Container(margin: const EdgeInsets.only(bottom: 11), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFF0EDF3))), child: Row(children: [Container(width: 68, height: 68, alignment: Alignment.center, decoration: BoxDecoration(color: const Color(0xFFFFF4EB), borderRadius: BorderRadius.circular(14)), child: Text(item.emoji, style: const TextStyle(fontSize: 36))), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.name, style: const TextStyle(fontWeight: FontWeight.w800, color: ink)), const SizedBox(height: 3), Text(item.detail, style: const TextStyle(color: muted, fontSize: 11)), const SizedBox(height: 7), Text('₹${item.price}', style: const TextStyle(fontWeight: FontWeight.w900, color: purple, fontSize: 15))])), count == 0 ? OutlinedButton(onPressed: onAdd, style: OutlinedButton.styleFrom(foregroundColor: purple, side: const BorderSide(color: purple), padding: const EdgeInsets.symmetric(horizontal: 14)), child: const Text('ADD')) : Row(children: [IconButton(onPressed: onRemove, icon: const Icon(Icons.remove_circle_outline, color: purple)), Text('$count', style: const TextStyle(fontWeight: FontWeight.w900)), IconButton(onPressed: onAdd, icon: const Icon(Icons.add_circle, color: purple))]) ]));
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});
  @override Widget build(BuildContext context) {
    final services = [('Electrician', '💡', 'Fan, light, wiring & repairs'), ('Plumber', '🔧', 'Tap, pipe and bathroom repairs'), ('Carpenter', '🪚', 'Furniture and woodwork'), ('Painter', '🖌️', 'Wall painting and touch-ups'), ('Mason', '🧱', 'Small construction and repairs'), ('Salon at home', '💇', 'Haircut and grooming')];
    return ListView(padding: const EdgeInsets.all(18), children: [const SectionTitle('Home services', 'Trusted help, right at your doorstep'), const SizedBox(height: 16), Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [purple, deepPurple]), borderRadius: BorderRadius.circular(20)), child: const Row(children: [Expanded(child: Text('Your home,\nin good hands.', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 23))), Text('🧰', style: TextStyle(fontSize: 52))])), const SizedBox(height: 18), ...services.map((s) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF0EDF3))), child: Row(children: [Container(width: 52, height: 52, alignment: Alignment.center, decoration: BoxDecoration(color: const Color(0xFFF2ECFA), borderRadius: BorderRadius.circular(14)), child: Text(s.$2, style: const TextStyle(fontSize: 27))), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.$1, style: const TextStyle(fontWeight: FontWeight.w900, color: ink)), Text(s.$3, style: const TextStyle(fontSize: 11, color: muted))])), FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${s.$1} booking will be available after setup.'))), style: FilledButton.styleFrom(backgroundColor: purple), child: const Text('Book'))])))]);
  }
}

class CartPage extends StatelessWidget {
  final Map<String, int> cart; final int total; final ValueChanged<String> onAdd, onRemove;
  const CartPage({super.key, required this.cart, required this.total, required this.onAdd, required this.onRemove});
  @override Widget build(BuildContext context) {
    final items = products.where((p) => (cart[p.name] ?? 0) > 0).toList();
    return ListView(padding: const EdgeInsets.all(18), children: [const SectionTitle('Your cart', 'Review your JhatPat picks'), const SizedBox(height: 16), if (items.isEmpty) Container(padding: const EdgeInsets.symmetric(vertical: 48), child: const Column(children: [Text('🛍️', style: TextStyle(fontSize: 58)), SizedBox(height: 12), Text('Your cart is empty', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)), Text('Add something you love from Shop.', style: TextStyle(color: muted))])) else ...items.map((p) => ProductTile(item: p, count: cart[p.name] ?? 0, onAdd: () => onAdd(p.name), onRemove: () => onRemove(p.name))), if (items.isNotEmpty) Container(padding: const EdgeInsets.all(17), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Item total', style: TextStyle(color: muted)), Text('₹$total', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18))]), const SizedBox(height: 12), SizedBox(width: double.infinity, child: FilledButton(onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Checkout'), content: const Text('This demo is ready for address, delivery and payment integration.'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))])), style: FilledButton.styleFrom(backgroundColor: purple, padding: const EdgeInsets.symmetric(vertical: 15)), child: const Text('Proceed to checkout')))]))]);
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [const SectionTitle('Your profile', 'Manage your JhatPat account'), const SizedBox(height: 18), Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(gradient: const LinearGradient(colors: [deepPurple, purple]), borderRadius: BorderRadius.circular(20)), child: const Row(children: [CircleAvatar(radius: 27, backgroundColor: Colors.white24, child: Icon(Icons.person, color: Colors.white, size: 30)), SizedBox(width: 13), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Welcome to JhatPat', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900)), Text('Your everyday local app', style: TextStyle(color: Colors.white70, fontSize: 12))])])), const SizedBox(height: 14), for (final row in [(Icons.receipt_long, 'My orders'), (Icons.location_on_outlined, 'Saved addresses'), (Icons.support_agent, 'Help & support'), (Icons.info_outline, 'About JhatPat')]) ListTile(leading: Icon(row.$1, color: purple), title: Text(row.$2, style: const TextStyle(fontWeight: FontWeight.w700)), trailing: const Icon(Icons.chevron_right), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${row.$2} will be connected in the next phase.'))))]);
}
