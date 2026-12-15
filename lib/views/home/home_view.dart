// ============================================================
// home_view.dart
// المسؤولية: الصلاة القادمة + اختصارات + آية اليوم
// المرحلة في الدليل: ١ ثم ٢ ثم ٣
// المرجع: lib/views/home/home_view.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:awwab/controllers/home_controller.dart';
import 'package:awwab/views/more/more_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:awwab/core/app_colors.dart';

class HomeView extends GetView<homeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'السلام عليكم',
        ),
      ),
      body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(children: [
            SizedBox(
                width: double.infinity,
                child: Card(
                    color: AppColors.emerald,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text('الصلاة القادمة',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(color: AppColors.successBg)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('الظهر',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineLarge!
                                    .copyWith(color: Colors.white)),
                            Text('٠١:٢٤:١٠',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(color: AppColors.gold)),
                          ],
                        ),
                        Text('متبقٍّ على الأذان • ١٢:٠٥ م',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium!
                                .copyWith(color: AppColors.successBg)),
                      ],
                    ))),
            SizedBox(height: 200, child: MoreView()),
            SizedBox(
              width: double.infinity,
              child: Card(
                child: Card(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('آية اليوم',
                        style: Theme.of(context).textTheme.bodyMedium),
                    Text('اقرأ باسم ربك الذي خلق',
                        style: Theme.of(context).textTheme.bodyMedium),
                    Text('العلق • 1',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                )),
              ),
            )
          ])),
    );
  }
}
