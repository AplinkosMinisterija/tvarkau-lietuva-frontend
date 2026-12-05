import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'copyright_support_tag.dart';
import 'footer_consultation.dart';
import 'footer_contacts.dart';
import 'footer_description.dart';
import 'footer_link.dart';

class Footer extends StatelessWidget {
  const Footer({
    super.key,
    required this.width,
    required this.isMobile,
    required this.onErrorReportPress,
  });

  final double width;
  final bool isMobile;
  final VoidCallback onErrorReportPress;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final available =
              constraints.hasBoundedWidth ? constraints.maxWidth : width;
          final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
          final layoutWidth = available / textScale;
          final compact = layoutWidth < 580;
          final stacked = layoutWidth < 825;
          final gutter = (available * .0225).clamp(16.0, 40.0).toDouble();
          final directory = FooterConsultationInformation(
              width: available, isMobile: compact);
          final about = FooterDescription(
              width: available,
              isMobile: compact,
              onErrorReportPress: onErrorReportPress);
          final outerGutter = (available * .0136).clamp(12.0, 24.0).toDouble();
          return Padding(
            padding: EdgeInsets.fromLTRB(
                outerGutter,
                (available * .014).clamp(14.0, 25.0).toDouble(),
                outerGutter,
                0),
            child: SelectionArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _EmergencyBanner(width: available, compact: compact),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      compact ? 8 : gutter,
                      (available * .021).clamp(22.0, 38.0).toDouble(),
                      compact ? 8 : gutter,
                      (available * .024).clamp(24.0, 44.0).toDouble(),
                    ),
                    child: stacked
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              directory,
                              const SizedBox(height: 24),
                              about
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 187, child: directory),
                              SizedBox(
                                  width: (available * .052)
                                      .clamp(32.0, 94.0)
                                      .toDouble()),
                              Expanded(flex: 100, child: about),
                            ],
                          ),
                  ),
                  FooterContacts(width: available),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        6,
                        (available * .0127).clamp(16.0, 24.0).toDouble(),
                        6,
                        (available * .019).clamp(19.0, 34.0).toDouble()),
                    child: CopyrightSupportTag(
                        width: available, isMobile: isMobile),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmergencyBanner extends StatelessWidget {
  const _EmergencyBanner({required this.width, required this.compact});

  final double width;
  final bool compact;

  static const contours = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 360 100">
  <g fill="none" stroke="#87b99c" stroke-width="1.3">
    <path d="M5 108C24 68 66 44 108 39S146 12 164-12"/>
    <path d="M48 110C67 67 90 55 119 62S163 44 180 29 217 35 230 9 250-4 258-14"/>
    <path d="M91 109C116 82 136 101 157 76S193 38 216 50 259 65 270 42 264 21 256 6 266-10 279-15"/>
    <path d="M135 111C164 101 168 75 193 68S222 77 243 78 278 67 286 46 299 13 311-8"/>
    <path d="M178 108C202 79 224 112 258 96S298 64 304 45 329 22 343 1 363-4 370-9"/>
  </g>
</svg>''';

  @override
  Widget build(BuildContext context) {
    final title = Semantics(
      header: true,
      child: Text(
        'Pastebėjote galimą aplinkosaugos pažeidimą?',
        style: TextStyle(
            color: footerInk,
            fontWeight: FontWeight.w700,
            fontSize: (width * .0182).clamp(20.0, 33.0).toDouble(),
            height: 1.16,
            letterSpacing: -.5),
      ),
    );
    final number = Container(
      decoration: BoxDecoration(
          color: const Color(0xFF03442A),
          borderRadius: BorderRadius.circular(9)),
      padding: EdgeInsets.symmetric(
          horizontal:
              compact ? 14 : (width * .0215).clamp(18.0, 38.0).toDouble(),
          vertical: (width * .0062).clamp(7.0, 11.0).toDouble()),
      child: Text('Skambinti 112',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize:
                  compact ? 18 : (width * .0168).clamp(19.0, 30.0).toDouble(),
              height: 1.2)),
    );
    final vertical = (width * .007).clamp(8.0, 13.0).toDouble();
    return ClipRRect(
      borderRadius:
          BorderRadius.circular((width * .008).clamp(9.0, 15.0).toDouble()),
      child: ColoredBox(
        color: const Color(0xFFE8F3EC),
        child: Stack(
          children: [
            Positioned.fill(
              child: FractionallySizedBox(
                alignment:
                    compact ? Alignment.centerRight : const Alignment(.45, 0),
                widthFactor: compact ? .4 : .23,
                child: Opacity(
                    opacity: compact ? .35 : 1,
                    child: SvgPicture.string(contours,
                        fit: BoxFit.cover, excludeFromSemantics: true)),
              ),
            ),
            Padding(
              padding: compact
                  ? const EdgeInsets.all(16)
                  : EdgeInsets.fromLTRB(
                      (width * .0225).clamp(16.0, 40.0).toDouble(),
                      vertical,
                      (width * .012).clamp(14.0, 22.0).toDouble(),
                      vertical),
              child: compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [title, const SizedBox(height: 12), number])
                  : Row(children: [
                      Expanded(child: title),
                      const SizedBox(width: 18),
                      number
                    ]),
            ),
          ],
        ),
      ),
    );
  }
}
