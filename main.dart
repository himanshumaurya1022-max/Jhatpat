import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const purple = Color(0xFF4E0D6E);
const yellow = Color(0xFFFFC400);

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

// x, y, w, h: home.jpg में उस चीज़ की तस्वीर की जगह
class Item {
  const Item(this.name, this.price, this.x, this.y, this.w, this.h);
  final String name;
  final int price; // उदाहरण रेट (सेवाओं में 0)
  final double x, y, w, h;
}

const foods = [
  Item('पिज़्ज़ा', 150, 21, 838, 100, 52),
  Item('बर्गर', 60, 138, 838, 100, 52),
  Item('मोमोज़', 50, 255, 838, 100, 52),
  Item('चाउमीन', 70, 371, 838, 100, 52),
  Item('समोसा (2 पीस)', 30, 487, 838, 100, 52),
  Item('जलेबी 250g', 60, 605, 838, 100, 52),
  Item('वेज बिरयानी', 120, 728, 838, 100, 52),
  Item('रोटी (4)', 40, 22, 936, 100, 51),
  Item('पराठा (2)', 50, 138, 936, 100, 51),
  Item('पूरी-सब्ज़ी', 60, 258, 936, 100, 51),
  Item('दाल-चावल', 80, 380, 936, 100, 51),
  Item('थाली', 120, 489, 936, 100, 51),
  Item('मिठाई 250g', 100, 614, 936, 100, 51),
];

const groceries = [
  Item('आटा 5kg', 220, 50, 1066, 100, 62),
  Item('चावल 1kg', 60, 175, 1066, 100, 62),
  Item('आलू 1kg', 25, 355, 1066, 100, 62),
  Item('टमाटर 500g', 20, 515, 1066, 100, 62),
  Item('केला 1 दर्जन', 60, 710, 1066, 100, 62),
  Item('प्याज़ 1kg', 30, 47, 1174, 80, 42),
  Item('हरी मिर्च 100g', 10, 165, 1174, 80, 42),
  Item('अदरक 100g', 15, 280, 1174, 80, 42),
  Item('लहसुन 100g', 20, 390, 1174, 80, 42),
  Item('धनिया 1 गड्डी', 10, 496, 1174, 80, 42),
  Item('नींबू (4)', 20, 602, 1174, 80, 42),
];

const workers = [
  Item('बिजली वाला', 0, 25, 1324, 110, 88),
  Item('प्लंबर', 0, 165, 1324, 110, 88),
  Item('राज मिस्त्री', 0, 305, 1324, 110, 88),
  Item('मज़दूर', 0, 445, 1324, 110, 88),
  Item('पंचर वाला', 0, 581, 1324, 110, 88),
  Item('नाई / पार्लर', 0, 720, 1324, 110, 88),
];

const interiors = [
  Item('वॉल पैनल', 0, 36, 1544, 66, 58),
  Item('फॉल्स सीलिंग', 0, 138, 1544, 66, 58),
  Item('पेंटिंग (रंगाई)', 0, 235, 1544, 66, 58),
  Item('कारपेंटर (बढ़ई)', 0, 324, 1544, 66, 58),
  Item('टाइल्स लगाना', 0, 409, 1544, 66, 58),
  Item('मॉड्यूलर किचन', 0, 501, 1544, 66, 58),
  Item('AC सेवा', 0, 591, 1544, 66, 58),
  Item('सफाई (हाउसकीपिंग)', 0, 682, 1544, 66, 58),
];

Widget picture(Item i, {double w = 64, double h = 56}) => SizedBox(
      width: w,
      height: h,
      child: FittedBox(
        child: SizedBox(
          width: i.w,
          height: i.h,
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topLeft,
              maxWidth: 852,
              maxHeight: 1679,
              child: Transform.translate(
                offset: Offset(-i.x, -i.y),
                child: Image.asset('home.jpg',
                    width: 852, height: 1679, fit: BoxFit.fill),
              ),
            ),
          ),
        ),
      ),
    );

const logo = Item('', 0, 25, 16, 400, 92);
const bannerArt = Item('', 0, 13, 282, 827, 276);

// दबाने पर बटन थोड़ा दबता है, ripple और हल्का कंपन
class Tap extends StatefulWidget {
  const Tap({super.key, required this.onTap, required this.child, this.color});
  final VoidCallback onTap;
  final Widget child;
  final Color? color;

  @override
  State<Tap> createState() => _TapState();
}

class _TapState extends State<Tap> {
  bool down = false;

  @override
  Widget build(BuildContext context) => AnimatedScale(
        scale: down ? 0.94 : 1,
        duration: const Duration(milliseconds: 100),
        child: Material(
          color: widget.color ?? Colors.white,
          elevation: 2,
          borderRadius: BorderRadius.circular(18),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onHighlightChanged: (v) => setState(() => down = v),
            onTap: () {
              HapticFeedback.lightImpact();
              widget.onTap();
            },
            child: widget.child,
          ),
        ),
      );
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0; // 0 होम, 1 खाना, 2 किराना, 3 सेवाएँ, 4 सैलून, 5 प्रोफ़ाइल
  bool shopSwitch = true;
  final cart = <Item, int>{};
  Timer? clock;

  bool get isOpen {
    final hour = DateTime.now().hour;
    return shopSwitch && hour >= 9 && hour < 21;
  }

  int get count => cart.values.fold(0, (a, b) => a + b);
  int get total =>
      cart.entries.fold(0, (sum, e) => sum + e.key.price * e.value);

  @override
  void initState() {
    super.initState();
    clock = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  @override
  void dispose() {
    clock?.cancel();
    super.dispose();
  }

  void go(int i) => setState(() => tab = i);

  void say(String text) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(text)));

  void book(String name) =>
      say('$name: यह अभी टेस्ट है, बुकिंग किसी को नहीं भेजी गई');

  String query = '';

  void add(Item f) {
    HapticFeedback.selectionClick();
    setState(() => cart[f] = (cart[f] ?? 0) + 1);
  }

  void remove(Item f) {
    setState(() {
      final n = (cart[f] ?? 0) - 1;
      if (n > 0) {
        cart[f] = n;
      } else {
        cart.remove(f);
      }
    });
  }

  // जोड़ें बटन, जोड़ने के बाद − गिनती +
  Widget stepper(Item f, bool enabled) {
    final n = cart[f] ?? 0;
    if (n == 0) {
      return SizedBox(
        height: 36,
        child: OutlinedButton(
          onPressed: enabled ? () => add(f) : null,
          child: Text(enabled ? 'जोड़ें' : 'बंद'),
        ),
      );
    }
    return Container(
      height: 36,
      decoration: BoxDecoration(
          color: purple, borderRadius: BorderRadius.circular(18)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 34),
          icon: const Icon(Icons.remove, color: Colors.white, size: 18),
          onPressed: () => remove(f),
        ),
        Text('$n',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 34),
          icon: const Icon(Icons.add, color: Colors.white, size: 18),
          onPressed: enabled ? () => add(f) : null,
        ),
      ]),
    );
  }

  Widget heading(String text, IconData icon, VoidCallback all) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 8, 6),
        child: Row(children: [
          Icon(icon, color: purple),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: purple)),
          ),
          TextButton(onPressed: all, child: const Text('सब देखें')),
        ]),
      );

  Widget strip(double height, List<Widget> children) => SizedBox(
        height: height,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          itemCount: children.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, i) => children[i],
        ),
      );

  Widget productTile(Item f, bool enabled) => Container(
        width: 122,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 6)],
        ),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              picture(f, w: 100, h: 64),
              Text(f.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('₹${f.price}'),
              stepper(f, enabled),
            ]),
      );

  Widget workerTile(Item i) => SizedBox(
        width: 104,
        child: Tap(
          color: const Color(0xFFF3E8FA),
          onTap: () => book(i.name),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                picture(i, w: 92, h: 72),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(i.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.bold)),
                ),
              ]),
        ),
      );

  Widget category(
          String name, Item art, Color color, Color text, int target) =>
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Tap(
            color: color,
            onTap: () => go(target),
            child: SizedBox(
              height: 108,
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    picture(art, w: 70, h: 52),
                    Text(name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            height: 1.2,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: text)),
                  ]),
            ),
          ),
        ),
      );

  Widget home() {
    final q = query.trim();
    final found = [...foods, ...groceries].where((i) => i.name.contains(q));
    final help = [...workers, ...interiors].where((i) => i.name.contains(q));
    return ListView(
      padding: const EdgeInsets.only(bottom: 90),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: Align(
              alignment: Alignment.centerLeft,
              child: picture(logo, w: 190, h: 44)),
        ),
        const ListTile(
          leading: Icon(Icons.location_on, color: purple),
          title: Text('घर पर डिलीवरी',
              style: TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('Gopiganj, Bhadohi · 221303'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextFormField(
            initialValue: query,
            onChanged: (v) => setState(() => query = v),
            decoration: InputDecoration(
              hintText: 'किराना, खाना या सेवा खोजें...',
              prefixIcon: const Icon(Icons.search, color: purple),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none),
            ),
          ),
        ),
        if (q.isNotEmpty) ...[
          for (final f in found) goods(f, !foods.contains(f) || isOpen),
          for (final i in help) service(i),
          if (found.isEmpty && help.isEmpty)
            const Padding(
                padding: EdgeInsets.all(24), child: Text('कुछ नहीं मिला')),
        ] else ...[
          Padding(
            padding: const EdgeInsets.all(16),
            child: Tap(
              onTap: () => go(1),
              child: AspectRatio(
                aspectRatio: 827 / 276,
                child: FittedBox(child: picture(bannerArt, w: 827, h: 276)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              category('खाना-\nमिठाई', const Item('', 0, 22, 677, 185, 94),
                  const Color(0xFFFFE6CC), const Color(0xFF7A1E14), 1),
              category('किराना-\nसब्ज़ी', const Item('', 0, 235, 665, 188, 104),
                  const Color(0xFFE1F5CC), const Color(0xFF145214), 2),
              category('घर की\nसेवा', const Item('', 0, 485, 594, 125, 96),
                  const Color(0xFF0B63E5), Colors.white, 3),
              category('सैलून\n', const Item('', 0, 678, 594, 140, 118),
                  const Color(0xFFFAD4F0), purple, 4),
            ]),
          ),
          heading('खाना-मिठाई', Icons.restaurant, () => go(1)),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: banner()),
          strip(178, [for (final f in foods) productTile(f, isOpen)]),
          heading('किराना, सब्ज़ी और फल', Icons.shopping_cart, () => go(2)),
          strip(178, [for (final g in groceries) productTile(g, true)]),
          heading('घर की सेवा', Icons.home_repair_service, () => go(3)),
          strip(136, [for (final w in workers) workerTile(w)]),
          heading('इंटीरियर और अन्य सेवाएँ', Icons.chair, () => go(3)),
          strip(136, [for (final i in interiors) workerTile(i)]),
        ],
      ],
    );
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

  Widget goods(Item f, bool enabled) => Card(
        child: ListTile(
          leading: picture(f),
          title: Text(f.name),
          subtitle: Text('₹${f.price} (उदाहरण)'),
          trailing: stepper(f, enabled),
        ),
      );

  Widget service(Item i) => Card(
        child: ListTile(
          leading: picture(i),
          title: Text(i.name),
          trailing: FilledButton(
              onPressed: () => book(i.name), child: const Text('बुक')),
        ),
      );

  Widget listPage(List<Widget> children) =>
      ListView(padding: const EdgeInsets.all(12), children: children);

  void openCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => StatefulBuilder(builder: (sheet, refresh) {
        final needsFood = cart.keys.any(foods.contains);
        final blocked = needsFood && !isOpen;
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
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
                    onPressed: () {
                      setState(() {
                        if (e.value > 1) {
                          cart[e.key] = e.value - 1;
                        } else {
                          cart.remove(e.key);
                        }
                      });
                      refresh(() {});
                    },
                  ),
                ),
              if (cart.isNotEmpty) ...[
                Text('कुल: ₹$total',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                if (blocked)
                  const Text('रेस्टोरेंट बंद है, खाना हटाकर ऑर्डर करें'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: blocked
                      ? null
                      : () {
                          Navigator.pop(sheet);
                          setState(cart.clear);
                          say('ऑर्डर हो गया (टेस्ट), कैश ऑन डिलीवरी');
                        },
                  child: const Text('कैश ऑन डिलीवरी से ऑर्डर करें'),
                ),
              ],
            ],
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      home,
      () => listPage([banner(), for (final f in foods) goods(f, isOpen)]),
      () => listPage([for (final g in groceries) goods(g, true)]),
      () => listPage([for (final i in [...workers, ...interiors]) service(i)]),
      () => listPage([service(workers.last)]),
      () => listPage([
            const Text('दुकानदार पैनल',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            banner(),
            SwitchListTile(
              title: const Text('रेस्टोरेंट चालू रखें'),
              value: shopSwitch,
              onChanged: (v) => setState(() => shopSwitch = v),
            ),
          ]),
    ];
    const titles = ['', 'खाना-मिठाई', 'किराना-सब्ज़ी', 'सेवाएँ', 'सैलून', 'प्रोफ़ाइल'];
    const icons = [
      Icons.home,
      Icons.restaurant,
      Icons.shopping_cart,
      Icons.build,
      Icons.content_cut,
      Icons.person,
    ];
    const labels = ['होम', 'खाना', 'किराना', 'सेवाएँ', 'सैलून', 'प्रोफ़ाइल'];
    return Scaffold(
      appBar: tab == 0
          ? null
          : AppBar(
              title: Text(titles[tab]),
              backgroundColor: purple,
              foregroundColor: Colors.white,
            ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: KeyedSubtree(key: ValueKey(tab), child: pages[tab]()),
        ),
      ),
      floatingActionButton: count == 0
          ? null
          : FloatingActionButton.extended(
              onPressed: openCart,
              backgroundColor: yellow,
              icon: const Icon(Icons.shopping_bag),
              label: Text('कार्ट $count · ₹$total'),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tab,
        onTap: go,
        type: BottomNavigationBarType.fixed,
        backgroundColor: purple,
        selectedItemColor: yellow,
        unselectedItemColor: Colors.white,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: [
          for (var i = 0; i < 6; i++)
            BottomNavigationBarItem(icon: Icon(icons[i]), label: labels[i]),
        ],
      ),
    );
  }
}
