import 'package:flutter/material.dart';

class CopyrightSupportTag extends StatelessWidget {
  const CopyrightSupportTag({
    super.key,
    required this.width,
    required this.isMobile,
  });

  final double width;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final fontSize =
        (width * .0125).clamp(isMobile ? 15.0 : 14.0, 22.0).toDouble();
    final style = TextStyle(
      color: Colors.black87,
      fontSize: fontSize,
      height: 1.35,
    );
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 18,
      runSpacing: 6,
      children: [
        Text('© ${DateTime.now().year}, Tvarkau Lietuvą', style: style),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ShaderMask(
              shaderCallback: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0057B7),
                  Color(0xFF0057B7),
                  Color(0xFFFFD700),
                  Color(0xFFFFD700),
                ],
                stops: [0, 0.5, 0.5, 1],
              ).createShader,
              blendMode: BlendMode.srcIn,
              child: Icon(Icons.favorite, size: fontSize * 1.45),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text('AAD remia Ukrainą iki pergalės', style: style),
            ),
          ],
        ),
      ],
    );
  }
}
