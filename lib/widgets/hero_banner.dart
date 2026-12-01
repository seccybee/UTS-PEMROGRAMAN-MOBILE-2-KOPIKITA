import 'package:flutter/material.dart';

class HeroBanner extends StatelessWidget {
  const HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 164),
      decoration: BoxDecoration(
        color: const Color(0xFF513426),
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -24, top: -40,
            child: Container(width: 180, height: 180,
              decoration: const BoxDecoration(shape: BoxShape.circle,
                color: Color(0xFF684735))),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 17, 8, 17),
            child: Row(
              children: [
                const Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('KOPI UNTUK HARI INI', style: TextStyle(
                        color: Color(0xFFE7B98E), fontSize: 10,
                        letterSpacing: 1.1, fontWeight: FontWeight.w700)),
                      SizedBox(height: 8),
                      Text('Good coffee,\ngood mood.', style: TextStyle(
                        color: Colors.white, fontSize: 24, height: 1.12,
                        fontWeight: FontWeight.w800)),
                      SizedBox(height: 9),
                      Text('Temukan rasa favoritmu.', style: TextStyle(
                        color: Color(0xFFF0DCC9), fontSize: 12)),
                    ],
                  ),
                ),
                Expanded(flex: 4, child: Image.asset('assets/images/hero.png',
                  height: 130, fit: BoxFit.contain, semanticLabel: 'Ilustrasi kopi susu')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
