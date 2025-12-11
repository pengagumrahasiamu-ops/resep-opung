import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Aktifkan fullscreen immersive mode
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    final bottomInset = MediaQuery.of(context).viewPadding.bottom;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner foto toko dengan margin atas agar tidak terlalu ke atas
            Container(
              margin: const EdgeInsets.only(top: 24),
              height: 510,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/banner.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Informasi toko
            Container(
              width: double.infinity,
              color: Colors.green[100],
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: const [
                  Text(
                    "Resep Opung Masakan Nusantara",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Menyajikan resep makanan, minuman, dan cemilan khas Indonesia.\n"
                    "Nikmati cita rasa tradisional dengan sentuhan modern.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Tombol masuk dengan padding ekstra agar tidak tertutup navigation bar
            Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, bottomInset + 32),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomePage()),
                  );
                },
                child: const Text(
                  "Masuk ke Aplikasi",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
