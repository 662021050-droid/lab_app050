import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.sarabunTextTheme(),
      ),
      home: const PhuketPage(),
    );
  }
}

class PhuketPage extends StatelessWidget {
  const PhuketPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Phuket', style: GoogleFonts.kanit(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปหลัก: ย่านเมืองเก่า
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
              child: Image.asset(
                'assets/phuket.jpg',
                width: double.infinity,
                height: 350,
                fit: BoxFit.cover,
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ชื่อและ Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Phuket Old Town', 
                            style: GoogleFonts.kanit(fontSize: 26, fontWeight: FontWeight.bold)),
                          const Text('Mueang Phuket, Phuket', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      const Row(
                        children: [
                          Icon(Icons.star, color: Colors.orange),
                          Text(' 4.7', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 25),
                  
                  // ส่วนแนะนำเพิ่มเติม (แกลเลอรี)
                  Text('บรรยากาศเพิ่มเติม', 
                    style: GoogleFonts.kanit(fontSize: 20, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 15),
                  
                  // แกลเลอรีรูปภาพที่คุณส่งมา
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _galleryCard('assets/promthep.jpg', 'แหลมพรหมเทพ'),
                        _galleryCard('assets/patong.jpg', 'หาดป่าตอง'),
                        _galleryCard('assets/maikhao.jpg', 'หาดไม้ขาว'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _galleryCard(String path, String title) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(path, fit: BoxFit.cover, width: 220),
            ),
          ),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.sarabun(fontSize: 15, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}