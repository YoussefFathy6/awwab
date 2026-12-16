// ============================================================
// location_service.dart
// المسؤولية: جلب الموقع مع الصلاحيات، وحفظ آخر موقع، وموقع احتياطي عند الرفض
// المرحلة في الدليل: ٣
// المرجع: lib/services/location_service.dart
// ============================================================
// TODO: اكتب هذا الملف بنفسك، ثم قارنه بالمرجع.
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'storage_service.dart';

class AppLocation {
  final double lat;
  final double lng;
  final bool isFallback;
  const AppLocation(this.lat, this.lng, {this.isFallback = false});
}

class LocationService extends GetxService {
  final _store = Get.find<StorageService>();

  // القاهرة كموقع احتياطي لو رفض المستخدم الصلاحية
  static const _fallback = AppLocation(30.0444, 31.2357, isFallback: true);

  Future<AppLocation> current() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return _last();
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        return _last();
      }
      final p = await Geolocator.getCurrentPosition(
        locationSettings:
            const LocationSettings(accuracy: LocationAccuracy.low),
      );
      await _store.write('lastLat', p.latitude);
      await _store.write('lastLng', p.longitude);
      return AppLocation(p.latitude, p.longitude);
    } catch (_) {
      return _last();
    }
  }

  AppLocation _last() {
    final lat = _store.read<double>('lastLat');
    final lng = _store.read<double>('lastLng');
    if (lat != null && lng != null) return AppLocation(lat, lng);
    return _fallback;
  }
}
