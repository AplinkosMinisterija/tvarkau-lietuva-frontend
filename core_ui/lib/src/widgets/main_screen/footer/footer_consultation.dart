import 'package:core/utils/url_launcher.dart';
import 'package:flutter/material.dart';

import 'footer_link.dart';

class FooterConsultationInformation extends StatelessWidget {
  const FooterConsultationInformation({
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
    final fontSize = (width * .0149).clamp(16.0, 27.0).toDouble();
    final spacing = (width * .0114).clamp(12.0, 21.0).toDouble();

    Widget contactRow(String title, String phone, String email,
        {String? note}) {
      final label = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: footerInk,
                  fontWeight: FontWeight.w700,
                  fontSize: fontSize,
                  height: 1.28)),
          if (note != null)
            Text(note,
                style: TextStyle(
                    color: Colors.black87,
                    fontSize: fontSize * .88,
                    height: 1.35)),
        ],
      );
      final phoneNumber = _PhoneNumber(number: phone, fontSize: fontSize);
      final emailLink = FooterLink(
          label: email,
          fontSize: fontSize,
          onTap: () =>
              LaunchUrl().launch('mailto:$email?subject=Konsultacija'));
      if (isMobile) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [label, const SizedBox(height: 4), phoneNumber, emailLink],
        );
      }
      return Row(
        children: [
          Expanded(flex: 34, child: label),
          const SizedBox(width: 10),
          Expanded(flex: 28, child: phoneNumber),
          const SizedBox(width: 10),
          Expanded(flex: 38, child: emailLink),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
            header: true,
            child: Text('Kontaktai', style: footerHeading(width))),
        SizedBox(height: spacing),
        contactRow('Konsultacijos', '+370 700 02022', 'konsultacijos@aad.am.lt',
            note: 'Darbo dienomis'),
        SizedBox(height: isMobile ? spacing : spacing * 2),
        contactRow('Bendrieji klausimai', '+370 5 216 3385', 'info@aad.am.lt'),
        if (onErrorReportPress != null)
          FooterLink(
              label: 'Pranešti apie sistemos klaidą',
              isLink: false,
              fontSize: fontSize,
              onTap: onErrorReportPress!),
      ],
    );
  }
}

class _PhoneNumber extends StatefulWidget {
  const _PhoneNumber({required this.number, required this.fontSize});

  final String number;
  final double fontSize;

  @override
  State<_PhoneNumber> createState() => _PhoneNumberState();
}

class _PhoneNumberState extends State<_PhoneNumber> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      constraints: BoxConstraints(
        minHeight: MediaQuery.sizeOf(context).width < 900 ? 44 : 32,
      ),
      child: MouseRegion(
        cursor: SystemMouseCursors.text,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Text(
          widget.number,
          style: TextStyle(
            color: footerGreen,
            fontSize: widget.fontSize,
            height: 1.35,
            decoration:
                _hovered ? TextDecoration.underline : TextDecoration.none,
          ),
        ),
      ),
    );
  }
}
