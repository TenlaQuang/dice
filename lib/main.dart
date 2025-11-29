import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(
      const MaterialApp(
        debugShowCheckedModeBanner: false, // Tắt chữ debug ở góc
        home: BallPage(),
      ),
    );

class BallPage extends StatelessWidget {
  const BallPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Mở rộng body lên cả phần tai thỏ (status bar)
      extendBodyBehindAppBar: true, 
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Làm trong suốt AppBar
        elevation: 0, // Bỏ bóng đổ
        centerTitle: true,
        title: const Text(
          'Roll Dice App',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ),
      // Dùng Container chứa Gradient làm nền
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4A148C), // Tím đậm
              Color(0xFF1A237E), // Xanh dương đậm
            ],
          ),
        ),
        child: const Dice(),
      ),
    );
  }
}

class Dice extends StatefulWidget {
  const Dice({Key? key}) : super(key: key);

  @override
  _BallState createState() => _BallState();
}

class _BallState extends State<Dice> {
  int indexDiceOne = 1;
  int indexDiceTwo = 1;

  // Hàm lắc xúc xắc tách riêng để dễ gọi
  void rollDice() {
    setState(() {
      // Sửa thành 6 để ra số từ 1 đến 6 (bản cũ là 1-5)
      indexDiceOne = Random().nextInt(5) + 1;
      indexDiceTwo = Random().nextInt(5) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Phần hiển thị xúc xắc
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: rollDice, // Bấm vào ảnh cũng xoay
                    child: Padding(
                      padding: const EdgeInsets.all(12.0), // Tạo khoảng cách
                      child: Image.asset(
                        'assets/images/dice-$indexDiceOne.png',
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: rollDice,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/images/dice-$indexDiceTwo.png',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 50), // Khoảng cách giữa xúc xắc và nút

          // Nút bấm đẹp hơn
          ElevatedButton(
            onPressed: rollDice,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber[400], // Màu nút nổi bật
              foregroundColor: Colors.black87, // Màu chữ
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // Bo tròn nút
              ),
              elevation: 5, // Đổ bóng cho nút
            ),
            child: const Text('ROLL IT!'),
          ),
        ],
      ),
    );
  }
}