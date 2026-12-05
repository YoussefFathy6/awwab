// ينزّل كتاب حديث من fawazahmed0/hadith-api ويحوّله لصيغة التطبيق.
// الاستخدام:
//   dart run tools/fetch_hadith.dart <edition> <id> "<العنوان>"
// مثال (تأكد من اسم الإصدار الصحيح أولاً من editions.json):
//   dart run tools/fetch_hadith.dart ara-nawawi nawawi "الأربعون النووية"
import 'dart:convert';
import 'dart:io';

const base = 'https://cdn.jsdelivr.net/gh/fawazahmed0/hadith-api@1';

Future<dynamic> _get(String url) async {
  final c = HttpClient();
  try {
    final req = await c.getUrl(Uri.parse(url));
    final res = await req.close();
    if (res.statusCode != 200) return null;
    return jsonDecode(await res.transform(utf8.decoder).join());
  } catch (_) {
    return null;
  } finally {
    c.close();
  }
}

String _grade(dynamic grades) {
  if (grades is! List || grades.isEmpty) return '';
  final g = grades.first;
  if (g is! Map) return '';
  final name = g['name'] ?? '';
  return name.toString().isEmpty ? '${g['grade']}' : '${g['grade']} ($name)';
}

String _ref(dynamic r) {
  if (r is! Map) return '';
  return 'كتاب ${r['book']}، حديث ${r['hadith']}';
}

Future<void> main(List<String> a) async {
  if (a.length < 3) {
    stderr.writeln('usage: dart run tools/fetch_hadith.dart <edition> <id> "<title>"');
    exit(64);
  }
  final edition = a[0], id = a[1], title = a[2];
  final data = await _get('$base/editions/$edition.min.json') ??
      await _get('$base/editions/$edition.json');
  if (data == null || data['hadiths'] is! List) {
    stderr.writeln('تعذّر تحميل الإصدار $edition (راجع editions.json)');
    exit(1);
  }
  final out = {
    'id': id,
    'title': title,
    'hadiths': [
      for (final h in data['hadiths'] as List)
        if (h['hadithnumber'] is num && (h['text'] ?? '').toString().isNotEmpty)
          {
            'number': (h['hadithnumber'] as num).toInt(),
            'text': h['text'],
            'grade': _grade(h['grades']),
            'reference': _ref(h['reference']),
          }
    ],
  };
  File('assets/data/hadith/$id.json').writeAsStringSync(jsonEncode(out));

  final idxFile = File('assets/data/hadith/index.json');
  final idx = jsonDecode(idxFile.readAsStringSync()) as Map<String, dynamic>;
  final books = (idx['books'] as List).cast<String>();
  if (!books.contains('$id.json')) books.add('$id.json');
  idxFile.writeAsStringSync(jsonEncode({'books': books}));
  stdout.writeln('تم: ${(out['hadiths'] as List).length} حديث -> assets/data/hadith/$id.json');
}
