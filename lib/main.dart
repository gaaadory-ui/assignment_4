import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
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
  int _currentIndex = 0;
  final TextEditingController _first = TextEditingController();
  final TextEditingController _second = TextEditingController();
  final List<Map<String, String>> _items = _itemData;

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomePage(),
      _buildSearchPage(),
      _buildSimpleText('صفحة الإعدادات'),
      _buildSimpleText('صفحة الحساب'),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(_pageTitle())),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            label: 'البحث',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'الإعدادات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'الحساب',
          ),
        ],
      ),
    );
  }

  String _pageTitle() {
    switch (_currentIndex) {
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'البحث';
      case 2:
        return 'الإعدادات';
      case 3:
        return 'الحساب';
      default:
        return '';
    }
  }

  Widget _buildHomePage() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _first,
            decoration: const InputDecoration(
              labelText: 'الحقل الأول',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _second,
            readOnly: true,
            decoration: const InputDecoration(
              labelText: 'الحقل الثاني',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _second.text = _first.text;
              });
            },
            child: const Text('انسخ القيمة إلى الحقل الثاني'),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchPage() {
    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.bookmark),
          title: Text(_items[index]['title'] ?? ''),
          subtitle: Text(_items[index]['subtitle'] ?? ''),
        );
      },
    );
  }

  Widget _buildSimpleText(String text) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

const List<Map<String, String>> _itemData = [
  {'title': 'كتاب تعلم البرمجة', 'subtitle': 'يتناول أساسيات بايثون للمبتدئين'},
  {'title': 'دورة تصميم واجهات', 'subtitle': 'يشرح مبادئ UX/UI مع أمثلة بسيطة'},
  {
    'title': 'دليل الرحلات القصيرة',
    'subtitle': 'أفضل وجهات لعطلة نهاية الأسبوع',
  },
  {'title': 'وصفة قهوة مختصة', 'subtitle': 'طريقة تحضير لاتيه في المنزل'},
  {'title': 'مسار لياقة منزلية', 'subtitle': 'تمارين بسيطة بدون معدات'},
  {'title': 'كتاب تطوير الذات', 'subtitle': 'خطوات لبناء عادات جيدة'},
  {'title': 'دليل تعلم العربية', 'subtitle': 'قواعد أساسية وتمارين يومية'},
  {'title': 'خطة ادخار شهرية', 'subtitle': 'نموذج لتقسيم الدخل وادخار 20%'},
  {'title': 'أدوات إنتاجية', 'subtitle': 'تطبيقات لتنظيم الوقت والمهام'},
  {'title': 'ملخص رواية كلاسيكية', 'subtitle': 'أبرز الشخصيات والأحداث'},
  {'title': 'كورس تصوير بالجوال', 'subtitle': 'إعدادات وأفكار لقطات احترافية'},
  {
    'title': 'قائمة قراءة 2025',
    'subtitle': 'كتب مقترحة في التقنية وريادة الأعمال',
  },
  {'title': 'مذكرة تعلم جافاسكربت', 'subtitle': 'أمثلة مختصرة على الأساسيات'},
  {'title': 'خريطة تعلم Flutter', 'subtitle': 'من الودجت إلى بناء التطبيقات'},
  {'title': 'معدات مكتب منزلي', 'subtitle': 'شاشة وكرسي ولوحة مفاتيح مريحة'},
  {'title': 'وصفة خبز سريع', 'subtitle': 'تحضير رغيف خلال ساعة'},
  {'title': 'جدول مذاكرة للامتحانات', 'subtitle': 'توزيع الساعات حسب الأولوية'},
  {'title': 'بودكاست تقنية', 'subtitle': 'حلقات عن الذكاء الاصطناعي والسحابة'},
  {'title': 'مسلسلات قصيرة', 'subtitle': 'أعمال لا تتجاوز ثماني حلقات'},
  {'title': 'أفكار هدايا بسيطة', 'subtitle': 'اقتراحات تحت 20 دولار'},
  {'title': 'مرجع أوامر Git', 'subtitle': 'أوامر شائعة مع أمثلة قصيرة'},
  {'title': 'دليل طبخ للمبتدئين', 'subtitle': 'أساسيات السكاكين والبهارات'},
  {'title': 'خطة مشي يومية', 'subtitle': 'كيف تصل إلى 8000 خطوة بسهولة'},
  {'title': 'نصائح اجتماع أونلاين', 'subtitle': 'تحضير سريع وضبط الميكروفون'},
  {'title': 'ملخص كتاب إدارة وقت', 'subtitle': 'تطبيق مصفوفة آيزنهاور'},
  {'title': 'مسار تعلم تحليل بيانات', 'subtitle': 'بايثون وباندا ورسوم بيانية'},
  {'title': 'أدوات مطبخ أساسية', 'subtitle': 'ما يلزم لشقة جديدة'},
  {'title': 'خطة تنظيف أسبوعية', 'subtitle': 'تقسيم المهام على الأيام'},
  {'title': 'أفكار محتوى إنستغرام', 'subtitle': 'عناصر لجدولة 10 منشورات'},
  {'title': 'تحدي قراءة شهر', 'subtitle': 'كتاب كل أسبوع مع ملخص'},
  {'title': 'كتابة سيرة ذاتية', 'subtitle': 'تنسيق واضح ونقاط إنجازات'},
  {'title': 'مهام انتقال مسكن', 'subtitle': 'خطوات من التغليف إلى النقل'},
  {'title': 'أساسيات أمن سيبراني', 'subtitle': 'كلمات مرور ومصادقة ثنائية'},
  {'title': 'وصفات فطور سريع', 'subtitle': 'شوفان وعجة وتوست أفوكادو'},
  {'title': 'دليل شراء لابتوب', 'subtitle': 'المعالج والذاكرة وعمر البطارية'},
  {'title': 'تزيين مكتب منزلي', 'subtitle': 'إضاءة خافتة ونباتات صغيرة'},
  {'title': 'تمارين استرخاء قصيرة', 'subtitle': 'تنفس عميق وإطالة الرقبة'},
  {'title': 'كتابة بريد مهني', 'subtitle': 'عناوين واضحة وخاتمة محددة'},
  {'title': 'أدوات رسم رقمي', 'subtitle': 'أقلام لوحية وبرامج مجانية'},
  {'title': 'تعلم لغة جديدة', 'subtitle': '30 دقيقة يومياً مع تطبيقات'},
  {'title': 'سيرة لينكدإن قوية', 'subtitle': 'ملخص احترافي وكلمات مفتاحية'},
  {'title': 'قائمة تشغيل تركيز', 'subtitle': 'موسيقى هادئة للعمل والدراسة'},
  {'title': 'أفكار مشاريع تخرج', 'subtitle': 'نماذج تقنية وتطبيقات مجتمعية'},
  {'title': 'نصائح للعمل الحر', 'subtitle': 'التسعير والعقود والتواصل'},
  {'title': 'وصفة مكرونة سريعة', 'subtitle': 'صلصة طماطم بالأعشاب في 15 دقيقة'},
  {'title': 'اختصارات VS Code', 'subtitle': 'لتسريع الإنتاجية اليومية'},
  {'title': 'خطة ادخار للسفر', 'subtitle': 'ميزانية أسبوعية وتخفيض المصروفات'},
  {'title': 'جدول شرب ماء', 'subtitle': 'تذكيرات موزعة خلال اليوم'},
  {'title': 'حقيبة سفر جاهزة', 'subtitle': 'قائمة ملابس وشواحن ومستندات'},
  {'title': 'عشاء خفيف وسريع', 'subtitle': 'سلطات وشوربات وسندويشات بسيطة'},
];
