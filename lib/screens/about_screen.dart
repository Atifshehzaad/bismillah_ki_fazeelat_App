import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تعارف (About Us)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             Center(
               child: Container(
                 width: 100,
                 height: 100,
                 decoration: const BoxDecoration(
                   shape: BoxShape.circle,
                   image: DecorationImage(image: AssetImage('assets/images/logo.png')),
                 ),
               ),
             ),
             const SizedBox(height: 20),
             const Text(
               'بسم اللہ کی فضیلت اور برکات',
               textAlign: TextAlign.center,
               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.goldAccent),
             ),
             const SizedBox(height: 20),
             _buildSection('ایپ کا مقصد (Our Mission)', 
               '\"فضیلتِ بسم اللہ\" ایپ بنانے کا مقصد امتِ مسلمہ کو قرآن کریم کی اس عظیم آیت کی برکات اور فضائل سے روشناس کرانا ہے۔ آج کی بھاگتی دوڑتی زندگی میں ہم اکثر چھوٹے چھوٹے مسنون اعمال بھول جاتے ہیں۔ یہ ایپ ایک ادنیٰ سی کوشش ہے کہ ہم سنتِ نبوی ﷺ کو زندہ کریں اور اپنے ہر کام کا آغاز اللہ کے بابرکت نام سے کرنے کی عادت ڈالیں۔'),
             
             _buildSection('خالصتاً لوجہ اللہ (Purely for the Sake of Allah)', 
               'میں اللہ کو گواہ بنا کر یہ اقرار کرتا ہوں کہ یہ ایپلیکیشن خالصتاً اللہ تعالیٰ کی رضا اور دین کی سربلندی کے لیے تیار کی گئی ہے۔\n• اس ایپ میں کسی قسم کے اشتہارات (Ads) نہیں ہیں۔\n• اس کا مقصد کوئی مالی فائدہ یا دنیاوی کمائی حاصل کرنا نہیں ہے۔\n• یہ ایپ تمام مسلمانوں کے لیے بالکل مفت اور صدقہ جاریہ ہے۔'),

             _buildSection('مواد کی استناد اور حوالہ جات', 
               'دین کے معاملے میں احتیاط لازم ہے۔ اس ایپ میں شامل تمام مواد (آیات، احادیث، اور مسائل) کو مستند ذرائع سے اخذ کرنے کی مکمل کوشش کی گئی ہے۔\n• احادیث کے لیے صحاحِ ستہ اور دیگر معتبر کتب سے مدد لی گئی ہے۔\n• تفسیری نکات کے لیے مستند تفاسیر (جیسے ابنِ کثیر، معارف القرآن) کا مطالعہ کیا گیا ہے۔'),

             _buildSection('غلطی اور معافی', 
               'انسان خطا کا پتلا ہے اور کمال صرف اللہ کی ذات کو حاصل ہے۔ اس ایپ کی تیاری اور مواد کی ترتیب میں انتہائی احتیاط برتی گئی ہے، تاہم پھر بھی اگر کوئی بشری غلطی، کوتاہی یا ٹائپنگ کی غلطی رہ گئی ہو تو میں اللہ تعالیٰ سے دست بستہ معافی کا طلبگار ہوں۔ قارئین سے بھی گزارش ہے کہ اگر انہیں کوئی غلطی نظر آئے تو اسے میری اصلاح کی نیت سے ضرور مطلع کریں، تاکہ اسے درست کیا جا سکے۔'),
            
             _buildSection('دعائے قبولیت', 
               'یا اللہ! میری اس ٹوٹی پھوٹی کوشش کو اپنی بارگاہ میں قبول فرما۔ اسے میرے لیے، میرے والدین (ریاست علی صاحب و اہلیہ) اور میرے اساتذہ کے لیے مغفرت کا ذریعہ اور صدقہ جاریہ بنا۔ یا اللہ! جو بھی مسلمان اس ایپ کے ذریعے تیرے نام کی برکت حاصل کرے، اس کا ثواب میری آخرت کے نامہ اعمال میں شامل فرما۔ (آمین یا رب العالمین)'),

             _buildSection('التماسِ دعا', 
               'آپ تمام صارفین سے عاجزانہ گزارش ہے کہ جب بھی آپ "بسم اللہ" کی برکات سے مستفید ہوں، تو مجھے اور میرے اہلِ خانہ کو اپنی نیک دعاؤں میں ضرور یاد رکھیں۔'),

             _buildSection('طالب دعا', 'عاطف شہزاد'),
             const SizedBox(height: 30),
             const Center(child: Text('Version 1.0.0', style: TextStyle(color: Colors.grey))),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // In RTL, Start is Right
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.goldAccent), textAlign: TextAlign.right),
          const SizedBox(height: 5),
          Text(content, style: const TextStyle(fontSize: 16, height: 1.6), textAlign: TextAlign.right),
        ],
      ),
    );
  }
}
