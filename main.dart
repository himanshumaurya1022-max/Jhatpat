import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const ink = Color(0xFF20212A);
const deep = Color(0xFF24113D);
const purple = Color(0xFF6336B5);
const orange = Color(0xFFFF6B35);
const bg = Color(0xFFF7F7FA);
const headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deep, purple]);

// टेस्ट OTP: असली SMS/Call के लिए OTP सेवा जोड़नी होगी
const testOtp = '123456';

late SharedPreferences prefs;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  runApp(const JhatPatApp());
}

class JhatPatApp extends StatelessWidget {
  const JhatPatApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'JhatPat',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: purple, primary: purple),
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFFFFFCFF),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: ink),
        ),
        home: const Root(),
      );
}

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  bool logged = prefs.getString('phone') != null;

  @override
  Widget build(BuildContext context) => logged
      ? Shell(onLogout: () {
          prefs.remove('phone');
          prefs.remove('address');
          setState(() => logged = false);
        })
      : Login(onDone: () => setState(() => logged = true));
}

// x, y, w, h: home.jpg में तस्वीर की जगह
class Item {
  const Item(this.name, this.price, this.x, this.y, this.w, this.h);
  final String name;
  final int price; // उदाहरण रेट
  final double x, y, w, h;
}

const logo = Item('', 0, 25, 16, 432, 92);
const foodArt = Item('', 0, 22, 677, 185, 94);
const groceryArt = Item('', 0, 235, 665, 188, 104);
const serviceArt = Item('', 0, 485, 594, 125, 96);
const salonArt = Item('', 0, 678, 594, 140, 118);

const foods = [
  Item('पिज़्ज़ा', 150, 21, 838, 100, 52),
  Item('बर्गर', 60, 138, 838, 100, 52),
  Item('मोमोज़', 50, 255, 838, 100, 52),
  Item('चाउमीन', 70, 371, 838, 100, 52),
  Item('समोसा (2)', 30, 487, 838, 100, 52),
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
  Item('पेंटिंग', 0, 235, 1544, 66, 58),
  Item('कारपेंटर', 0, 324, 1544, 66, 58),
  Item('टाइल्स', 0, 409, 1544, 66, 58),
  Item('मॉड्यूलर किचन', 0, 501, 1544, 66, 58),
  Item('AC सेवा', 0, 591, 1544, 66, 58),
  Item('सफाई', 0, 682, 1544, 66, 58),
];


String visualFor(Item i) {
  if (i.name.isEmpty) {
    if (i.x == 25 && i.y == 16) return '⚡';
    if (i.x == 22 && i.y == 677) return '🍔';
    if (i.x == 235 && i.y == 665) return '🥬';
    if (i.x == 485 && i.y == 594) return '🛠️';
    if (i.x == 678 && i.y == 594) return '💈';
    return '🛍️';
  }
  final n = i.name;
  if (n.contains('पिज़्ज़ा')) return '🍕';
  if (n.contains('बर्गर')) return '🍔';
  if (n.contains('मोमोज़')) return '🥟';
  if (n.contains('चाउमीन')) return '🍜';
  if (n.contains('समोसा')) return '🥟';
  if (n.contains('जलेबी')) return '🍥';
  if (n.contains('बिरयानी')) return '🍛';
  if (n.contains('रोटी') || n.contains('पराठा')) return '🫓';
  if (n.contains('पूरी')) return '🍲';
  if (n.contains('दाल') || n.contains('थाली')) return '🍱';
  if (n.contains('मिठाई')) return '🍬';
  if (n.contains('आटा')) return '🌾';
  if (n.contains('चावल')) return '🍚';
  if (n.contains('आलू')) return '🥔';
  if (n.contains('टमाटर')) return '🍅';
  if (n.contains('केला')) return '🍌';
  if (n.contains('प्याज़')) return '🧅';
  if (n.contains('मिर्च')) return '🌶️';
  if (n.contains('अदरक')) return '🫚';
  if (n.contains('लहसुन')) return '🧄';
  if (n.contains('धनिया')) return '🌿';
  if (n.contains('नींबू')) return '🍋';
  if (n.contains('बिजली')) return '👷';
  if (n.contains('प्लंबर')) return '🧑‍🔧';
  if (n.contains('मिस्त्री') || n.contains('मज़दूर')) return '🧱';
  if (n.contains('पंचर')) return '🛞';
  if (n.contains('नाई') || n.contains('पार्लर')) return '💇';
  if (n.contains('वॉल')) return '🪵';
  if (n.contains('सीलिंग')) return '💡';
  if (n.contains('पेंटिंग')) return '🖌️';
  if (n.contains('कारपेंटर')) return '🪚';
  if (n.contains('टाइल्स')) return '🧱';
  if (n.contains('किचन')) return '🍽️';
  if (n.contains('AC')) return '❄️';
  if (n.contains('सफाई')) return '🧹';
  return '✨';
}

Widget picture(Item i, double w, double h) {
  final emoji = visualFor(i);
  final isLogo = i.name.isEmpty && i.x == 25 && i.y == 16;
  return SizedBox(
    width: w,
    height: h,
    child: Container(
      decoration: BoxDecoration(
        color: isLogo ? const Color(0xFFFFF1E8) : const Color(0xFFF5EFFA),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.center,
      child: isLogo
          ? Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('🛍️', style: TextStyle(fontSize: 23)),
                const SizedBox(width: 5),
                Text(
                  'JhatPat',
                  style: TextStyle(
                    fontSize: (w * 0.19).clamp(16, 27),
                    fontWeight: FontWeight.w900,
                    color: deep,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            )
          : Text(emoji, style: TextStyle(fontSize: (h * 0.55).clamp(24, 58))),
    ),
  );
}


BoxDecoration card([Color color = Colors.white]) => BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFFEDEBF1)),
      boxShadow: const [
        BoxShadow(color: Color(0x0D21133A), blurRadius: 18, offset: Offset(0, 7))
      ],
    );

Widget logoPill() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: card(),
      child: picture(logo, 160, 34),
    );

class Login extends StatefulWidget {
  const Login({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final phone = TextEditingController();
  final otp = TextEditingController();
  bool sent = false;
  String via = 'SMS';
  String error = '';

  @override
  void dispose() {
    phone.dispose();
    otp.dispose();
    super.dispose();
  }

  void send(String how) {
    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(phone.text)) {
      setState(() => error = 'सही 10 अंकों का मोबाइल नंबर डालें');
      return;
    }
    setState(() {
      via = how;
      sent = true;
      error = '';
    });
  }

  void verify() {
    if (otp.text != testOtp) {
      setState(() => error = 'गलत OTP');
      return;
    }
    prefs.setString('phone', phone.text);
    widget.onDone();
  }

  InputDecoration box(String label) => InputDecoration(
        labelText: label,
        counterText: '',
        filled: true,
        fillColor: bg,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none),
      );

  Widget bigButton(String text, VoidCallback onTap) => SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14))),
          onPressed: onTap,
          child: Text(text,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Container(
          decoration: const BoxDecoration(gradient: headerGradient),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(children: [
                  logoPill(),
                  const SizedBox(height: 16),
                  const Text('हर ज़रूरत, घर तक',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: card(),
                    child: Column(children: [
                      TextField(
                        controller: phone,
                        enabled: !sent,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        decoration: box('मोबाइल नंबर'),
                      ),
                      const SizedBox(height: 12),
                      if (!sent) ...[
                        bigButton('SMS से OTP पाएँ', () => send('SMS')),
                        TextButton.icon(
                          onPressed: () => send('Call'),
                          icon: const Icon(Icons.call),
                          label: const Text('Call से OTP पाएँ'),
                        ),
                      ] else ...[
                        Text('टेस्ट मोड: अभी कोई $via नहीं आता। OTP $testOtp डालें',
                            textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        TextField(
                          controller: otp,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          decoration: box('OTP'),
                        ),
                        const SizedBox(height: 12),
                        bigButton('लॉगिन करें', verify),
                        TextButton(
                          onPressed: () => setState(() {
                            sent = false;
                            error = '';
                          }),
                          child: const Text('नंबर बदलें'),
                        ),
                      ],
                      if (error.isNotEmpty)
                        Text(error, style: const TextStyle(color: Colors.red)),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
        ),
      );
}

// अपने आप खिसकने वाला बैनर
class Slider3 extends StatefulWidget {
  const Slider3({super.key, required this.onTap});
  final void Function(int tab) onTap;

  @override
  State<Slider3> createState() => _Slider3State();
}

class _Slider3State extends State<Slider3> {
  final pages = PageController(viewportFraction: 0.92);
  int now = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!pages.hasClients) return;
      pages.animateToPage((now + 1) % 3,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    pages.dispose();
    super.dispose();
  }

  Widget slide(String title, String sub, Item art, Color color, int tab) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: GestureDetector(
          onTap: () => widget.onTap(tab),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: card(color),
            child: Row(children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title,
                            style: const TextStyle(
                                color: ink,
                                fontSize: 22,
                                height: 1.3,
                                fontWeight: FontWeight.w800)),
                        Text(sub, style: const TextStyle(color: ink)),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                              color: orange,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Text('अभी देखें →',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ]),
                ),
              ),
              picture(art, 140, 110),
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Column(children: [
        SizedBox(
          height: 170,
          child: PageView(
            controller: pages,
            onPageChanged: (i) => setState(() => now = i),
            children: [
              slide('गरमा-गरम\nखाना', 'घर बैठे मंगाएँ', foodArt,
                  const Color(0xFFFFE6CC), 1),
              slide('ताज़ा किराना\nऔर सब्ज़ी', 'आसपास की दुकान से', groceryArt,
                  const Color(0xFFE1F5CC), 2),
              slide('घर का कोई\nभी काम', 'कारीगर बुलाएँ', workers.first,
                  const Color(0xFFF0E6FA), 3),
            ],
          ),
        ),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          for (var i = 0; i < 3; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.all(3),
              width: now == i ? 22 : 7,
              height: 7,
              decoration: BoxDecoration(
                  color: now == i ? purple : const Color(0xFFD5C8E0),
                  borderRadius: BorderRadius.circular(4)),
            ),
        ]),
      ]);
}

class Shell extends StatefulWidget {
  const Shell({super.key, required this.onLogout});
  final VoidCallback onLogout;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;
  bool shopSwitch = true;
  String query = '';
  final cart = <Item, int>{};
  Timer? clock;

  bool get isOpen {
    final hour = DateTime.now().hour;
    return shopSwitch && hour >= 9 && hour < 21;
  }

  String get address => prefs.getString('address') ?? '';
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

  Future<void> editAddress() async {
    var house = address;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheet) => Padding(
        padding: EdgeInsets.fromLTRB(
            20, 20, 20, MediaQuery.of(sheet).viewInsets.bottom + 20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('डिलीवरी का पता',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          TextFormField(
            initialValue: house,
            maxLines: 3,
            onChanged: (v) => house = v,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'घर, मोहल्ला, पहचान, गाँव/कस्बा, PIN',
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                prefs.setString('address', house.trim());
                Navigator.pop(sheet);
              },
              child: const Text('पता सेव करें'),
            ),
          ),
        ]),
      ),
    );
    if (mounted) setState(() {});
  }

  Widget stepper(Item f, bool enabled) {
    final n = cart[f] ?? 0;
    if (n == 0) {
      return SizedBox(
        height: 34,
        child: OutlinedButton(
          style: OutlinedButton.styleFrom(
              foregroundColor: orange,
              side: const BorderSide(color: orange),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10))),
          onPressed: enabled ? () => add(f) : null,
          child: Text(enabled ? 'ADD +' : 'बंद'),
        ),
      );
    }
    Widget half(IconData icon, VoidCallback? tap) => InkWell(
          onTap: tap,
          child: SizedBox(
              width: 32,
              height: 34,
              child: Icon(icon, color: Colors.white, size: 18)),
        );
    return Material(
      color: orange,
      borderRadius: BorderRadius.circular(10),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        half(Icons.remove, () => remove(f)),
        Text('$n',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold)),
        half(Icons.add, enabled ? () => add(f) : null),
      ]),
    );
  }

  Widget productTile(Item f, bool enabled) => Container(
        width: 154,
        padding: const EdgeInsets.all(10),
        decoration: card(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              height: 92,
              width: double.infinity,
              color: const Color(0xFFFFF3E9),
              alignment: Alignment.center,
              child: picture(f, 132, 82),
            ),
          ),
          const SizedBox(height: 9),
          Text(f.name, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 13)),
          const Spacer(),
          Row(children: [
            Expanded(child: Text('₹${f.price}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: ink))),
            stepper(f, enabled),
          ]),
        ]),
      );

  Widget row(Item f, bool enabled) => Container(
        margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
        padding: const EdgeInsets.all(12),
        decoration: card(),
        child: Row(children: [
          picture(f, 72, 60),
          const SizedBox(width: 12),
          Expanded(child: Text('${f.name}\n₹${f.price}')),
          stepper(f, enabled),
        ]),
      );

  Widget service(Item i) => Container(
        margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
        padding: const EdgeInsets.all(12),
        decoration: card(),
        child: Row(children: [
          picture(i, 72, 60),
          const SizedBox(width: 12),
          Expanded(child: Text(i.name)),
          FilledButton(onPressed: () => book(i.name), child: const Text('बुक')),
        ]),
      );

  Widget heading(String text, int target) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 8, 4),
        child: Row(children: [
          Expanded(
            child: Text(text,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w800, color: ink)),
          ),
          TextButton(
              onPressed: () => go(target), child: const Text('सब देखें')),
        ]),
      );

  Widget strip(double height, List<Widget> children) => SizedBox(
        height: height,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
          itemCount: children.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, i) => children[i],
        ),
      );

  Widget workerTile(Item i) => GestureDetector(
        onTap: () => book(i.name),
        child: Container(
          width: 104,
          decoration: card(),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                picture(i, 88, 70),
                Text(i.name,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: const TextStyle(
                        fontSize: 12, fontWeight: FontWeight.w700)),
              ]),
        ),
      );

  Widget category(String name, Item art, Color color, int target) => Expanded(
        child: GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            go(target);
          },
          child: Container(
            height: 104,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: card(color),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  picture(art, 70, 52),
                  Text(name,
                      style: const TextStyle(
                          fontSize: 13,
                          color: ink,
                          fontWeight: FontWeight.w800)),
                ]),
          ),
        ),
      );

  Widget header() => Container(
        padding: EdgeInsets.fromLTRB(
            16, MediaQuery.of(context).padding.top + 12, 16, 20),
        decoration: const BoxDecoration(
          gradient: headerGradient,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Container(width: 42, height: 42, decoration: BoxDecoration(color: Colors.white.withOpacity(.16), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 27)),
            const SizedBox(width: 10),
            const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('JhatPat', style: TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.w900, letterSpacing: -.5)),
              Text('Saaman bhi, seva bhi — jhatpat', style: TextStyle(color: Color(0xFFE9DDF8), fontSize: 11)),
            ])),
            IconButton(onPressed: openCart, icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white)),
          ]),
          const SizedBox(height: 14),
          InkWell(
            onTap: editAddress,
            child: Row(children: [
              const Icon(Icons.location_on, color: orange),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                    address.isEmpty ? 'अपना पता डालें' : address,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white),
            ]),
          ),
          const SizedBox(height: 14),
          TextFormField(
            initialValue: query,
            onChanged: (v) => setState(() => query = v),
            decoration: InputDecoration(
              hintText: 'डिश, मिठाई, किराना या सेवा खोजें...',
              prefixIcon: const Icon(Icons.search, color: purple),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none),
            ),
          ),
        ]),
      );

  Widget home() {
    final q = query.trim();
    final found = [...foods, ...groceries].where((i) => i.name.contains(q));
    final help = [...workers, ...interiors].where((i) => i.name.contains(q));
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        header(),
        if (q.isNotEmpty) ...[
          for (final f in found) row(f, !foods.contains(f) || isOpen),
          for (final i in help) service(i),
          if (found.isEmpty && help.isEmpty)
            const Padding(
                padding: EdgeInsets.all(24), child: Text('कुछ नहीं मिला')),
        ] else ...[
          const SizedBox(height: 8),
          Slider3(onTap: go),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              category('खाना', foodArt, const Color(0xFFFFE6CC), 1),
              category('किराना', groceryArt, const Color(0xFFE1F5CC), 2),
              category('होम सर्विस', serviceArt, const Color(0xFFDCEBFF), 3),
              category('सैलून', salonArt, const Color(0xFFFAD4F0), 4),
            ]),
          ),
          heading('आज क्या मंगवाना है?', 1),
          if (!isOpen) notice(),
          strip(196, [for (final f in foods) productTile(f, isOpen)]),
          heading('ताज़ा किराना और सब्ज़ी', 2),
          strip(196, [for (final g in groceries) productTile(g, true)]),
          heading('घर की सेवाएँ', 3),
          strip(142, [for (final w in workers) workerTile(w)]),
          heading('इंटीरियर और अन्य काम', 3),
          strip(142, [for (final i in interiors) workerTile(i)]),
        ],
      ],
    );
  }

  Widget notice() => Container(
        margin: const EdgeInsets.fromLTRB(16, 6, 16, 6),
        padding: const EdgeInsets.all(14),
        decoration:
            card(isOpen ? const Color(0xFFDDF5E3) : const Color(0xFFFFE1DC)),
        child: Text(
            isOpen
                ? 'रेस्टोरेंट खुला है'
                : 'रेस्टोरेंट बंद है (समय: सुबह 9 से रात 9)',
            style: const TextStyle(fontWeight: FontWeight.bold)),
      );

  Widget listPage(String title, List<Widget> children) => Column(children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
              20, MediaQuery.of(context).padding.top + 16, 20, 18),
          decoration: const BoxDecoration(gradient: headerGradient),
          child: Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800)),
        ),
        Expanded(
          child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: children),
        ),
      ]);

  void openCart() {
    if (cart.isEmpty) {
      say('आपका कार्ट अभी खाली है');
      return;
    }
    String payment = 'Cash on Delivery';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => StatefulBuilder(builder: (sheet, refresh) {
        final blocked = cart.keys.any(foods.contains) && !isOpen;
        return Container(
          constraints: BoxConstraints(maxHeight: MediaQuery.of(sheet).size.height * .86),
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
          child: SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(18, 12, 18, 20), shrinkWrap: true, children: [
            Center(child: Container(width: 42, height: 4, decoration: BoxDecoration(color: const Color(0xFFD8D5DE), borderRadius: BorderRadius.circular(4)))),
            const SizedBox(height: 16),
            const Text('आपका कार्ट', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: ink)),
            const SizedBox(height: 8),
            for (final e in cart.entries.toList())
              ListTile(contentPadding: EdgeInsets.zero, title: Text('${e.key.name} × ${e.value}', style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text('₹${e.key.price} each'), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Text('₹${e.key.price * e.value}', style: const TextStyle(fontWeight: FontWeight.bold)), IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () { remove(e.key); refresh(() {}); })])),
            const Divider(height: 24),
            ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.location_on_outlined, color: purple), title: Text(address.isEmpty ? 'Delivery address add karein' : address, maxLines: 2, overflow: TextOverflow.ellipsis), trailing: TextButton(onPressed: () { Navigator.pop(sheet); editAddress(); }, child: const Text('EDIT'))),
            const SizedBox(height: 8),
            const Text('Payment method', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 6),
            for (final method in ['Cash on Delivery', 'UPI / Online payment'])
              RadioListTile<String>(contentPadding: EdgeInsets.zero, value: method, groupValue: payment, onChanged: (v) => refresh(() => payment = v!), title: Text(method), secondary: Icon(method.startsWith('UPI') ? Icons.account_balance_wallet_outlined : Icons.payments_outlined, color: purple)),
            Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)), child: Row(children: [const Expanded(child: Text('Total amount', style: TextStyle(fontWeight: FontWeight.w700))), Text('₹$total', style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: ink))])),
            if (blocked) const Padding(padding: EdgeInsets.only(top: 8), child: Text('रेस्टोरेंट बंद है, खाना हटाकर ऑर्डर करें', style: TextStyle(color: Colors.red))),
            const SizedBox(height: 12),
            SizedBox(height: 52, child: FilledButton(onPressed: blocked ? null : () {
              if (address.isEmpty) { Navigator.pop(sheet); editAddress(); return; }
              Navigator.pop(sheet);
              if (payment.startsWith('UPI')) {
                say('UPI payment abhi demo mode mein hai — payment gateway connect karna hoga');
              } else {
                setState(cart.clear);
                say('Order request demo mein ready hai. Live order ke liye backend chahiye.');
              }
            }, style: FilledButton.styleFrom(backgroundColor: orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: Text(payment.startsWith('UPI') ? 'Continue to pay ₹$total' : 'Place order · ₹$total', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)))),
            const SizedBox(height: 6),
            const Text('Online payment aur real order processing activate karne ke liye payment gateway + backend integration zaroori hai.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.black54)),
          ])),
        );
      }),
    );
  }

  Widget cartBar() => Padding(
        padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
        child: Material(
          color: deep,
          borderRadius: BorderRadius.circular(16),
          elevation: 6,
          child: InkWell(
            onTap: openCart,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Expanded(
                  child: Text('$count आइटम  |  ₹$total',
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w800)),
                ),
                const Text('कार्ट देखें  →',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w800)),
              ]),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final pages = [
      home,
      () => listPage('खाना-मिठाई',
          [notice(), for (final f in foods) row(f, isOpen)]),
      () => listPage(
          'किराना-सब्ज़ी', [for (final g in groceries) row(g, true)]),
      () => listPage('सेवाएँ',
          [for (final i in [...workers, ...interiors]) service(i)]),
      () => listPage('सैलून', [service(workers.last)]),
      () => listPage('प्रोफ़ाइल', [
            ListTile(
              leading: const Icon(Icons.phone),
              title: Text('+91 ${prefs.getString('phone') ?? ''}'),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: Text(address.isEmpty ? 'पता डालें' : address),
              trailing: const Icon(Icons.edit),
              onTap: editAddress,
            ),
            notice(),
            SwitchListTile(
              title: const Text('दुकानदार: रेस्टोरेंट चालू रखें'),
              value: shopSwitch,
              onChanged: (v) => setState(() => shopSwitch = v),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('लॉगआउट'),
              onTap: widget.onLogout,
            ),
          ]),
    ];
    const icons = [
      Icons.home_rounded,
      Icons.restaurant_rounded,
      Icons.shopping_basket_rounded,
      Icons.handyman_rounded,
      Icons.content_cut_rounded,
      Icons.person_rounded,
    ];
    const labels = ['होम', 'खाना', 'किराना', 'सेवाएँ', 'सैलून', 'प्रोफ़ाइल'];
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: pages[tab](),
        bottomNavigationBar:
            Column(mainAxisSize: MainAxisSize.min, children: [
          if (count > 0) cartBar(),
          BottomNavigationBar(
            currentIndex: tab,
            onTap: go,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: purple,
            unselectedItemColor: const Color(0xFF857A8F),
            selectedFontSize: 11,
            unselectedFontSize: 11,
            items: [
              for (var i = 0; i < 6; i++)
                BottomNavigationBarItem(
                    icon: Icon(icons[i]), label: labels[i]),
            ],
          ),
        ]),
      ),
    );
  }
}
