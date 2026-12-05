const _d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

/// يحوّل الأرقام الإنجليزية لعربية: 12 -> ١٢
String arNum(Object n) => n.toString().split('').map((c) {
      final i = int.tryParse(c);
      return i == null ? c : _d[i];
    }).join();

String two(int n) => n.toString().padLeft(2, '0');

/// Duration -> ٠١:٠٢:٠٥
String arDuration(Duration d) =>
    arNum('${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}');

/// DateTime -> ١٢:٠٥ م
String arTime(DateTime t) {
  final h = t.hour % 12 == 0 ? 12 : t.hour % 12;
  return '${arNum('${two(h)}:${two(t.minute)}')} ${t.hour < 12 ? 'ص' : 'م'}';
}
