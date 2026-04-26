import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const Magic8BallApp());
}

class Magic8BallApp extends StatelessWidget {
  const Magic8BallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magic 8 Ball',
      theme: ThemeData(
        fontFamily: 'Plus Jakarta Sans', // Hoặc để mặc định nếu chưa cài font
      ),
      home: const BallPage(),
    );
  }
}

class BallPage extends StatelessWidget {
  const BallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Nền xanh da trời nhạt
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'MAGIC 8 BALL',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 24,
                letterSpacing: 2.0,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 80), 
            
            // Gọi Widget Quả Cầu
            const MagicBall(),
            
            const SizedBox(height: 60), 
            
            const Text(
              'Chạm vào quả cầu để hỏi',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MagicBall extends StatefulWidget {
  const MagicBall({super.key});

  @override
  State<MagicBall> createState() => _MagicBallState();
}

class _MagicBallState extends State<MagicBall> {
  String _currentAnswer = "MAYBE"; 

  final List<String> _answers = [
    "YES", "NO", "MAYBE", "ASK AGAIN", "SIGNS POINT TO YES",
    "DON'T COUNT ON IT", "MOST LIKELY", "REPLY HAZY", "TRY AGAIN",
    "WITHOUT A DOUBT", "CANNOT PREDICT NOW", "CONCENTRATE AND ASK AGAIN",
    "MY SOURCES SAY NO", "OUTLOOK GOOD", "OUTLOOK NOT SO GOOD", "VERY DOUBTFUL",
  ];

  void _showRandomAnswer() {
    setState(() {
      _currentAnswer = _answers[Random().nextInt(_answers.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showRandomAnswer,
      child: Container(
        width: 280, 
        height: 280,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white, 
          gradient: RadialGradient(
            center: const Alignment(-0.2, -0.2), 
            radius: 0.8,
            colors: [
              Colors.white,
              Colors.grey.shade100,
              Colors.grey.shade200,
              Colors.grey.shade400, 
            ],
            stops: const [0.0, 0.4, 0.7, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 130, // Khung đen mở rộng
            height: 130,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,
            ),
            child: Center(
              // Bù trừ trọng tâm của tam giác
              child: Transform.translate(
                offset: const Offset(0, -12), 
                child: TriangleWithText(text: _currentAnswer),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TriangleWithText extends StatelessWidget {
  final String text;

  const TriangleWithText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(100, 95), 
      painter: TrianglePainter(),
      child: SizedBox(
        width: 100,
        height: 95,
        child: Align(
          alignment: const Alignment(0.0, 0.5), // Ép chữ xuống nửa dưới của tam giác
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14, 
                height: 1.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0D47A1) 
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, 0); 
    path.lineTo(size.width, size.height); 
    path.lineTo(0, size.height); 
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}