import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, dynamic> results;

  ResultScreen({required this.results});

  final Map<String, Map<int, String>> explanations = {
    'lifePath': {
      1: 'Liderlik ve bağımsızlık odaklı bir yaşam yolunuz var',
      2: 'Denge ve uyum sağlayıcı bir rolünüz var',
      3: 'Yaratıcılık ve ifade gücü ön planda',
      4: 'Disiplin ve düzen önemli',
      5: 'Özgürlük ve değişime açık bir kişilik',
      6: 'Aile ve topluma hizmet odaklı bir yol',
      7: 'Bilgi ve derinlik arayışı',
      8: 'Başarı ve maddi zenginlik peşindesiniz',
      9: 'İnsana hizmet ve evrensel sevgi odaklı bir yol',
    },
    'destiny': {
      1: 'Başarı için liderlik etmelisiniz',
      2: 'İşbirliği ve uyum ön planda olmalı',
      3: 'Yaratıcılığı ve iletişimi kullanmalısınız',
      4: 'Disiplinli ve düzenli bir yol izlemelisiniz',
      5: 'Özgürlüğünüzü ve değişimi benimseyin',
      6: 'Aileye hizmet ve toplumsal sorumluluk ön planda olmalı',
      7: 'Zihinsel arayış ve içsel bilgiyi keşfetmelisiniz',
      8: 'Maddi başarı ve güç kazanma yolunda ilerlemelisiniz',
      9: 'İnsana hizmet ve toplum için bir şeyler yapmalısınız',
    },
    'soulUrge': {
      1: 'İçten gelen liderlik isteği',
      2: 'Uyum ve barış arayışı',
      3: 'Yaratıcılık ve kendini ifade etme arzusu',
      4: 'Çalışkanlık ve disiplin ihtiyacı',
      5: 'Özgürlük ve macera isteği',
      6: 'Aile ve hizmet duygusu',
      7: 'Bilgi ve derinlik arayışı',
      8: 'Başarı ve maddi zenginlik arzusu',
      9: 'Evrensel sevgi ve yardımlaşma duygusu',
    },
    'personality': {
      1: 'Güçlü bir kişilik sergiliyorsunuz',
      2: 'Nazik ve uyumlu bir kişiliğiniz var',
      3: 'Pozitif ve neşeli bir insansınız',
      4: 'Ciddi ve güvenilir bir karakteriniz var',
      5: 'Macera arayışınız var',
      6: 'Ailenizi ve sevdiklerinizi ön planda tutuyorsunuz',
      7: 'Derin ve gizemli bir yapınız var',
      8: 'Başarılı ve güçlü bir kişiliğiniz var',
      9: 'Yardımsever ve insancıl bir yapınız var',
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Numeroloji Sonuçları')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildResultCard('Yaşam Yolu Sayısı', results['lifePath'], explanations['lifePath']!),
            _buildResultCard('Kader Sayısı', results['destiny'], explanations['destiny']!),
            _buildResultCard('Ruh Arzusu Sayısı', results['soulUrge'], explanations['soulUrge']!),
            _buildResultCard('Kişilik Sayısı', results['personality'], explanations['personality']!),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard(String title, int number, Map<int, String> explanations) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$title: $number',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(explanations[number] ?? 'Açıklama bulunamadı'),
          ],
        ),
      ),
    );
  }
}
