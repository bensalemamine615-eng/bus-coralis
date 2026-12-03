
import 'package:flutter/material.dart';

void main() {
  runApp(const BusCoralisApp());
}

class BusCoralisApp extends StatelessWidget {
  const BusCoralisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bus Coralis',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0878C9),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Bus Coralis',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF0878C9),
          foregroundColor: Colors.white,
        ),
        body: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'مرحباً بك في Bus Coralis',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text('تتبع الحافلات والمسارات والمحطات'),
            const SizedBox(height: 20),

            Container(
              height: 230,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map,
                    size: 65,
                    color: Color(0xFF0878C9),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'خريطة الحافلات',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('سيتم ربط GPS والخرائط لاحقاً'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const BusOption(
              icon: Icons.directions_bus,
              title: 'الحافلات',
              subtitle: 'مشاهدة جميع الحافلات',
            ),
            const BusOption(
              icon: Icons.route,
              title: 'المسارات',
              subtitle: 'عرض خطوط سير الحافلات',
            ),
            const BusOption(
              icon: Icons.location_on,
              title: 'المحطات',
              subtitle: 'عرض مواقع محطات التوقف',
            ),
            const BusOption(
              icon: Icons.admin_panel_settings,
              title: 'الإدارة',
              subtitle: 'إدارة الحافلات والسائقين',
            ),
          ],
        ),
      ),
    );
  }
}

class BusOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const BusOption({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF0878C9),
          size: 32,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
