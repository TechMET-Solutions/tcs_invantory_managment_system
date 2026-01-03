import 'dart:math';
import 'package:flutter/material.dart';
import 'package:tcs_invantory_managment_system/dashbard/main_dashbard_screen.dart';

class CardAnimationScreen extends StatefulWidget {
  const CardAnimationScreen({super.key});
  @override
  State<CardAnimationScreen> createState() => _CardAnimationScreenState();
}
class _CardAnimationScreenState extends State<CardAnimationScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  bool startContinue = false;
  late AnimationController _continueController;
  late Animation<double> flipDownAnim;
  late Animation<double> cardsInAnim;
  late Animation<double> centerCardAnim;
  late Animation<double> loginAnim;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    cardsInAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
    );
    centerCardAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.65, curve: Curves.easeInOut),
    );

    loginAnim = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.65, 1.0, curve: Curves.easeOut),
    );
    _continueController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    flipDownAnim = CurvedAnimation(
      parent: _continueController,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _continueController.dispose();

    super.dispose();
  }

  /// ---------- Corner Cards ----------
  Widget cornerCard(Alignment start, double rot) {
    return AnimatedBuilder(
      animation: cardsInAnim,
      builder: (_, __) {
        return Opacity(
          opacity: 1 - centerCardAnim.value,
          child: Align(
            alignment:
                Alignment.lerp(start, Alignment.center, cardsInAnim.value)!,
            child: Transform.rotate(
              angle: rot * (1 - cardsInAnim.value),
              child: _card(200),
            ),
          ),
        );
      },
    );
  }

  Widget centerToTopLeft() {
    return AnimatedBuilder(
      animation: Listenable.merge([_controller, _continueController]),
      builder: (_, __) {
        if (_controller.value < 0.35) return const SizedBox();

        final double t = centerCardAnim.value;

        // intro spin → straight
        final double introAngle = (1 - t) * pi * 0.6;

        // continue flip
        final double continueAngle =
            startContinue ? pi * flipDownAnim.value : 0;

        // 👉 IMPORTANT: alignment logic
        final Alignment alignment =
            startContinue
                ? Alignment
                    .center // 👈 Continue click नंतर CENTER
                : Alignment.lerp(
                  Alignment.center,
                  const Alignment(-0.9, -0.9),
                  t,
                )!;

        return Align(
          alignment: alignment,
          child: Transform.rotate(
            angle: introAngle + continueAngle, // 👈 flip happens
            child: Transform.scale(scale: 1 - (0.45 * t), child: _card(300)),
          ),
        );
      },
    );
  }

  Widget _card(double size, {double spinValue = 0}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFFFA54A),
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Transform.rotate(
          angle: -pi * 0.8 * spinValue,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Image.asset('assets/images/logo.png', fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  /// ---------- LOGIN UI ----------
  Widget loginUI() {
    return AnimatedBuilder(
      animation: loginAnim,
      builder: (_, __) {
        return Transform.translate(
          offset: Offset(0, 450 * (1 - loginAnim.value)),
          child: Opacity(
            opacity: loginAnim.value,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 300, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "WELCOME BACK",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Log In to your Account",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const TextField(
                    decoration: InputDecoration(labelText: "Mobile Number"),
                  ),
                  const SizedBox(height: 20),
                  const TextField(
                    decoration: InputDecoration(labelText: "Password"),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          startContinue = true;
                          Future.delayed(const Duration(milliseconds: 900), () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HomeWithAnimatedDrawer(),
                              ),
                            );
                          });
                        });

                        _continueController.forward();
                      },

                      child: const Text("Continue"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// ---------- BUILD ----------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          cornerCard(Alignment.topLeft, -pi / 4),
          cornerCard(Alignment.topRight, pi / 4),
          cornerCard(Alignment.bottomLeft, pi / 6),
          cornerCard(Alignment.bottomRight, -pi / 6),
          centerToTopLeft(),
          loginUI(),
        ],
      ),
    );
  }
}
