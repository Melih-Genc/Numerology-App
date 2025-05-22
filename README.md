// main.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
runApp(MyApp());
}

class MyApp extends StatelessWidget {
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Numeroloji Rehberi',
theme: ThemeData(
primarySwatch: Colors.blue,
visualDensity: VisualDensity.adaptivePlatformDensity,
),
home: HomePage(),
);
}
}

// HomePage.dart
class HomePage extends StatefulWidget {
@override
_HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
final _formKey = GlobalKey<FormState>();
TextEditingController _nameController = TextEditingController();
TextEditingController _surnameController = TextEditingController();
DateTime? _selectedDate;

// Hesaplama fonksiyonları
Map<String, dynamic> calculateNumbers() {
String fullName = '${_nameController.text}${_surnameController.text}'.toUpperCase();
DateTime birthDate = _selectedDate!;

    // Hesaplamaları yap
    int lifePath = _calculateLifePath(birthDate);
    int destiny = _calculateDestiny(fullName);
    int soulUrge = _calculateSoulUrge(fullName);
    int personality = _calculatePersonality(fullName);

    return {
      'lifePath': lifePath,
      'destiny': destiny,
      'soulUrge': soulUrge,
      'personality': personality,
    };
}

int _calculateLifePath(DateTime birthDate) {
String dateStr = DateFormat('ddMMyyyy').format(birthDate);
int sum = dateStr.split('').map((c) => int.parse(c)).reduce((a, b) => a + b);
return _reduceToMasterNumber(sum);
}

int _calculateDestiny(String fullName) {
List<int> numbers = [];
for (var char in fullName.split('')) {
numbers.add(_letterToNumber(char));
}
int sum = numbers.reduce((a, b) => a + b);
return _reduceToMasterNumber(sum);
}

int _calculateSoulUrge(String fullName) {
RegExp vowels = RegExp(r'[AEUIOÂÎÛÜÖÖI]');
List<int> numbers = [];
for (var char in fullName.split('')) {
if (vowels.hasMatch(char)) {
numbers.add(_letterToNumber(char));
}
}
int sum = numbers.reduce((a, b) => a + b);
return _reduceToMasterNumber(sum);
}

int _calculatePersonality(String fullName) {
RegExp consonants = RegExp(r'[BCÇDFGHJKLMNPRSŞTVYZ]');
List<int> numbers = [];
for (var char in fullName.split('')) {
if (consonants.hasMatch(char)) {
numbers.add(_letterToNumber(char));
}
}
int sum = numbers.reduce((a, b) => a + b);
return _reduceToMasterNumber(sum);
}

int _letterToNumber(String letter) {
Map<String, int> letterMap = {
'A': 1, 'B': 2, 'C': 3, 'Ç': 3, 'D': 4, 'E': 5, 'F': 6,
'G': 7, 'Ğ': 7, 'H': 8, 'I': 9, 'İ': 9, 'J': 1, 'K': 2,
'L': 3, 'M': 4, 'N': 5, 'O': 6, 'Ö': 6, 'P': 7, 'Q': 8,
'R': 9, 'S': 1, 'Ş': 1, 'T': 2, 'U': 3, 'Ü': 3, 'V': 4,
'W': 5, 'X': 6, 'Y': 7, 'Z': 8
};
return letterMap[letter] ?? 0;
}

int _reduceToMasterNumber(int number) {
if ([11, 22, 33].contains(number)) return number;
while (number > 9) {
number = number.toString().split('').map((c) => int.parse(c)).reduce((a, b) => a + b);
}
return number;
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text('Numeroloji Analizi')),
body: Padding(
padding: EdgeInsets.all(16.0),
child: Form(
key: _formKey,
child: ListView(
children: [
TextFormField(
controller: _nameController,
decoration: InputDecoration(
labelText: 'Adınız',
border: OutlineInputBorder(),
),
validator: (value) => value!.isEmpty ? 'Lütfen adınızı girin' : null,
),
SizedBox(height: 16),
TextFormField(
controller: _surnameController,
decoration: InputDecoration(
labelText: 'Soyadınız',
border: OutlineInputBorder(),
),
validator: (value) => value!.isEmpty ? 'Lütfen soyadınızı girin' : null,
),
SizedBox(height: 16),
ListTile(
title: Text(
_selectedDate == null
? 'Doğum Tarihi Seçin'
: 'Doğum Tarihi: ${DateFormat('dd/MM/yyyy').format(_selectedDate!)}',
),
trailing: Icon(Icons.calendar_today),
onTap: () async {
final selected = await showDatePicker(
context: context,
initialDate: DateTime.now(),
firstDate: DateTime(1900),
lastDate: DateTime.now(),
);
if (selected != null) {
setState(() {
_selectedDate = selected;
});
}
},
),
SizedBox(height: 24),
ElevatedButton(
onPressed: () {
if (_formKey.currentState!.validate() && _selectedDate != null) {
final results = calculateNumbers();
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => ResultScreen(results: results),
),
);
}
},
child: Text('Analiz Yap'),
style: ElevatedButton.styleFrom(
padding: EdgeInsets.symmetric(vertical: 16),
),
),
],
),
),
),
);
}
}

// ResultScreen.dart
class ResultScreen extends StatelessWidget {
final Map<String, dynamic> results;

ResultScreen({required this.results});

final Map<String, Map<int, String>> explanations = {
'lifePath': {
1: 'Liderlik ve bağımsızlık odaklı bir yaşam yolunuz var',
2: 'Denge ve uyum sağlayıcı bir rolünüz var',
// Diğer sayılar için açıklamalar ekleyin
},
'destiny': {
1: 'Başarı için liderlik etmelisiniz',
// Diğer sayılar için açıklamalar ekleyin
},
'soulUrge': {
1: 'İçten gelen liderlik isteği',
// Diğer sayılar için açıklamalar ekleyin
},
'personality': {
1: 'Güçlü bir kişilik sergiliyorsunuz',
// Diğer sayılar için açıklamalar ekleyin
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