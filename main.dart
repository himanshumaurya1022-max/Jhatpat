import 'dart:async';
import 'package:flutter/material.dart';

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

Widget picture(Item i) => SizedBox(
      width: 64,
      height: 56,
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

  Widget home() => LayoutBuilder(builder: (context, box) {
        final s = box.maxWidth / 852;
        Widget spot(double l, double t, double r, double b, VoidCallback tap) =>
            Positioned(
              left: l * s,
              top: (t - 46) * s,
              width: (r - l) * s,
              height: (b - t) * s,
              child: GestureDetector(
                  behavior: HitTestBehavior.opaque, onTap: tap),
            );
        const lefts = [16.0, 156.0, 295.0, 436.0, 573.0, 710.0];
        return SingleChildScrollView(
          child: SizedBox(
            width: box.maxWidth,
            height: 1679 * s,
            child: Stack(children: [
              Image.asset('home.jpg', width: box.maxWidth, fit: BoxFit.fitWidth),
              spot(13, 328, 840, 604, () => go(1)),
              spot(13, 628, 215, 822, () => go(1)),
              spot(226, 628, 430, 822, () => go(2)),
              spot(442, 628, 650, 822, () => go(3)),
              spot(662, 628, 840, 822, () => go(4)),
              spot(13, 875, 840, 1062, () => go(1)),
              spot(13, 1110, 840, 1300, () => go(2)),
              for (var i = 0; i < 6; i++)
                spot(lefts[i], 1365, lefts[i] + 128, 1525,
                    () => book(workers[i].name)),
              spot(13, 1580, 840, 1712, () => go(3)),
            ]),
          ),
        );
      });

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
          trailing: FilledButton(
            onPressed: enabled
                ? () => setState(() => cart[f] = (cart[f] ?? 0) + 1)
                : null,
            child: const Text('जोड़ें'),
          ),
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
      body: SafeArea(child: pages[tab]()),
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
