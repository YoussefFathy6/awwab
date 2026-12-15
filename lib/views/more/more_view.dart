// ============================================================
// more_view.dart
// المسؤولية: قائمة: الأحاديث، القبلة، المسبحة، الشكاوى، الإعدادات
// المرحلة في الدليل: ١
// المرجع: lib/views/more/more_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/widgets.dart';
import '../../routes/app_routes.dart';

class MoreView extends StatelessWidget {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <(String, String)>[
      ('المصحف', AppRoutes.quran),
      ('الأذكار', AppRoutes.adhkar),
      ('الأحاديث', AppRoutes.hadith),
      ('القبلة', AppRoutes.qibla),
      ('المسبحة', AppRoutes.tasbeeh),
      ('الختمة', AppRoutes.settings),
    ];
    return GridView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.3,
        crossAxisSpacing: 10,
      ),
      children: [
        for (final i in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Get.toNamed(i.$2),
              child: AppCard(
                  child: Row(children: [
                Text(i.$1,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(fontWeight: FontWeight.bold)),
              ])),
            ),
          ),
      ],
    );
  }
}
