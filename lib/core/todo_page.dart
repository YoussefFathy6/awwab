import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

/// شاشة مؤقتة تظهر مكان أي شاشة لسه ما كتبتهاش.
/// كل ما تنهي شاشة، بدّل سطرها في routes/app_pages.dart من TodoPage لشاشتك الحقيقية.
class TodoPage extends StatelessWidget {
  final String title;
  const TodoPage(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TODO: $title')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('قائمة تنقل مؤقتة للتجربة:'),
          const SizedBox(height: 12),
          for (final e in AppRoutes.all.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ElevatedButton(
                onPressed: () => Get.toNamed(e.value),
                child: Text(e.key),
              ),
            ),
        ],
      ),
    );
  }
}
