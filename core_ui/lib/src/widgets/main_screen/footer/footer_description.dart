import 'package:flutter/material.dart';

import 'footer_link.dart';

class FooterDescription extends StatelessWidget {
  const FooterDescription({
    super.key,
    required this.width,
    required this.isMobile,
    this.onErrorReportPress,
  });

  final double width;
  final bool isMobile;
  final VoidCallback? onErrorReportPress;

  @override
  Widget build(BuildContext context) {
    final bodySize = (width * .0134).clamp(16.0, 24.0).toDouble();
    final style =
        TextStyle(fontSize: bodySize, height: 1.35, color: Colors.black87);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
            header: true,
            child: Text('Apie „Tvarkau Lietuvą“', style: footerHeading(width))),
        SizedBox(height: bodySize * .55),
        Text(
            'Žemėlapyje galite pažymėti atliekomis užterštą vietą ir stebėti savo pranešimo eigą.',
            style: style),
        if (onErrorReportPress != null) ...[
          SizedBox(height: isMobile ? 4 : bodySize * .6),
          FooterLink(
              label: 'Pranešti apie sistemos klaidą',
              isLink: false,
              fontSize: bodySize,
              onTap: onErrorReportPress!),
        ],
        SizedBox(height: isMobile ? 4 : bodySize * .6),
        Text('v1.0.1', style: style),
      ],
    );
  }
}
