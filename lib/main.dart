import 'package:flutter/material.dart';

void main() {
  runApp(const PdfMitraApp());
}

class PdfMitraApp extends StatefulWidget {
  const PdfMitraApp({super.key});

  @override
  State<PdfMitraApp> createState() => _PdfMitraAppState();
}

class _PdfMitraAppState extends State<PdfMitraApp> {
  bool isBengali = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PDF Mitra',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D9488),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(
        isBengali: isBengali,
        onToggleLanguage: () {
          setState(() {
            isBengali = !isBengali;
          });
        },
      ),
    );
  }
}

class PdfToolItem {
  final String bnTitle;
  final String enTitle;
  final String bnDesc;
  final String enDesc;
  final IconData icon;
  final Color color;

  const PdfToolItem({
    required this.bnTitle,
    required this.enTitle,
    required this.bnDesc,
    required this.enDesc,
    required this.icon,
    required this.color,
  });
}

class HomeScreen extends StatelessWidget {
  final bool isBengali;
  final VoidCallback onToggleLanguage;

  const HomeScreen({
    super.key,
    required this.isBengali,
    required this.onToggleLanguage,
  });

  static const List<PdfToolItem> tools = [
    PdfToolItem(bnTitle: 'PDF Merge', enTitle: 'PDF Merge', bnDesc: 'একাধিক PDF একসাথে যুক্ত করুন', enDesc: 'Combine multiple PDFs into one', icon: Icons.merge_type, color: Color(0xFF0D9488)),
    PdfToolItem(bnTitle: 'PDF Split', enTitle: 'PDF Split', bnDesc: 'PDF পেজ আলাদা করুন', enDesc: 'Split PDF into separate pages', icon: Icons.call_split, color: Color(0xFF2563EB)),
    PdfToolItem(bnTitle: 'Image to PDF', enTitle: 'Image to PDF', bnDesc: 'ছবি থেকে সহজে PDF বানান', enDesc: 'Convert images into a PDF', icon: Icons.image, color: Color(0xFFD97706)),
    PdfToolItem(bnTitle: 'PDF Compress', enTitle: 'PDF Compress', bnDesc: 'PDF ফাইলের সাইজ কমান', enDesc: 'Reduce PDF file size', icon: Icons.compress, color: Color(0xFF7C3AED)),
    PdfToolItem(bnTitle: 'PDF to Image', enTitle: 'PDF to Image', bnDesc: 'PDF পেজ ছবিতে রূপান্তর করুন', enDesc: 'Convert PDF pages to images', icon: Icons.photo_library, color: Color(0xFFDB2777)),
    PdfToolItem(bnTitle: 'PDF Reader', enTitle: 'PDF Reader', bnDesc: 'সহজে ও দ্রুত PDF পড়ুন', enDesc: 'Read PDFs smoothly', icon: Icons.menu_book, color: Color(0xFF059669)),
    PdfToolItem(bnTitle: 'Page Reorder', enTitle: 'Page Reorder', bnDesc: 'পেজের ক্রম পরিবর্তন করুন', enDesc: 'Reorder PDF pages easily', icon: Icons.low_priority, color: Color(0xFF4F46E5)),
    PdfToolItem(bnTitle: 'PDF Rotate', enTitle: 'PDF Rotate', bnDesc: 'PDF পেজ ঘোরান', enDesc: 'Rotate PDF pages', icon: Icons.rotate_right, color: Color(0xFFEA580C)),
    PdfToolItem(bnTitle: 'Password Protect', enTitle: 'Password Protect', bnDesc: 'PDF-এ পাসওয়ার্ড যুক্ত করুন', enDesc: 'Add password protection', icon: Icons.lock, color: Color(0xFFDC2626)),
    PdfToolItem(bnTitle: 'PDF Unlock', enTitle: 'PDF Unlock', bnDesc: 'অনুমোদিত ফাইলের লক খুলুন', enDesc: 'Unlock authorized PDF files', icon: Icons.lock_open, color: Color(0xFF0284C7)),
    PdfToolItem(bnTitle: 'PDF Print', enTitle: 'PDF Print', bnDesc: 'সরাসরি PDF প্রিন্ট করুন', enDesc: 'Print PDF directly', icon: Icons.print, color: Color(0xFF4B5563)),
    PdfToolItem(bnTitle: 'PDF Share', enTitle: 'PDF Share', bnDesc: 'সহজে PDF শেয়ার করুন', enDesc: 'Share PDF files quickly', icon: Icons.share, color: Color(0xFF16A34A)),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 3 : 2);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.picture_as_pdf),
            const SizedBox(width: 8),
            const Text('PDF Mitra', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: onToggleLanguage,
            icon: const Icon(Icons.language),
            label: Text(isBengali ? 'English' : 'বাংলা'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isBengali ? 'সব PDF টুলস এখন একদম বিনামূল্যে!' : 'All PDF Tools Free Forever!',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isBengali ? 'মোবাইল অ্যাপ ও ওয়েবসাইটে সহজ ও দ্রুত PDF কাজ করুন।' : 'Fast and easy PDF tools for mobile and web.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  isBengali ? 'জনপ্রিয় PDF টুলস' : 'PDF Tools',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.builder(
                    itemCount: tools.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.05,
                    ),
                    itemBuilder: (context, index) {
                      final item = tools[index];
                      return Card(
                        elevation: 1,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(isBengali ? '\${item.bnTitle} শীঘ্রই যুক্ত হচ্ছে!' : '\${item.enTitle} coming soon!'),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: item.color.withValues(alpha: 0.14),
                                  child: Icon(item.icon, color: item.color, size: 26),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  isBengali ? item.bnTitle : item.enTitle,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isBengali ? item.bnDesc : item.enDesc,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
