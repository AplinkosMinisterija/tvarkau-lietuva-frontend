import 'package:core/utils/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';

import 'footer_link.dart';

class FooterContacts extends StatelessWidget {
  const FooterContacts({super.key, required this.width});

  final double width;

  static final _departmentLocation = Uri.parse(
    'https://www.google.com/maps/place/Aplinkos+apsaugos+departamentas+prie+Aplinkos+ministerijos/'
    '@54.6724038,25.2570797,17z/data=!3m1!4b1!4m6!3m5!1s0x46dd959a4506ece3:0x9d8c56cbb40726e0'
    '!8m2!3d54.6724007!4d25.2596546!16s%2Fg%2F11tsn4l6lh?hl=lt',
  );

  @override
  Widget build(BuildContext context) {
    final launch = LaunchUrl().launch;
    final textScale = MediaQuery.textScalerOf(context).scale(16) / 16;
    final layoutWidth = width / textScale;
    final compact = layoutWidth < 580;
    final logo = Semantics(
      link: true,
      child: InkWell(
        onTap: () => launch('https://aad.lrv.lt/'),
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        splashFactory: NoSplash.splashFactory,
        child: SvgPicture.asset(
          'assets/svg/aad-logo-black.svg',
          width: compact ? 240 : (width * .207).clamp(190.0, 360.0).toDouble(),
          semanticsLabel:
              'Aplinkos apsaugos departamentas prie Aplinkos ministerijos',
        ),
      ),
    );
    final addressStyle = TextStyle(
      color: Colors.black87,
      fontSize: (width * .0118).clamp(15.0, 21.0).toDouble(),
      height: 1.35,
    );
    final address = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Biudžetinė įstaiga', style: addressStyle),
        Semantics(
          link: true,
          child: TextButton(
            onPressed: () =>
                launchUrl(_departmentLocation, webOnlyWindowName: '_blank'),
            style: ButtonStyle(
              padding: const WidgetStatePropertyAll(EdgeInsets.zero),
              minimumSize: const WidgetStatePropertyAll(Size.zero),
              tapTargetSize: compact
                  ? MaterialTapTargetSize.padded
                  : MaterialTapTargetSize.shrinkWrap,
              splashFactory: NoSplash.splashFactory,
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
              foregroundColor: const WidgetStatePropertyAll(Colors.black87),
              textStyle: WidgetStateProperty.resolveWith((states) =>
                  addressStyle.copyWith(
                      decoration: states.any((state) =>
                              state == WidgetState.hovered ||
                              state == WidgetState.focused ||
                              state == WidgetState.pressed)
                          ? TextDecoration.underline
                          : TextDecoration.none)),
            ),
            child: const Text('Smolensko g. 15, 03201 Vilnius'),
          ),
        ),
      ],
    );
    final socialSize = (width * .0132).clamp(16.0, 24.0).toDouble();
    final social = Wrap(
      spacing: (width * .031).clamp(20.0, 54.0).toDouble(),
      children: [
        FooterLink(
          label: 'Facebook',
          fontSize: socialSize,
          onTap: () =>
              launch('https://www.facebook.com/aplinkosapsaugosdepartamentas/'),
        ),
        FooterLink(
          label: 'LinkedIn',
          fontSize: socialSize,
          onTap: () => launch(
              'https://www.linkedin.com/company/aplinkos-apsaugos-departamentas/'),
        ),
      ],
    );
    final gap = (width * .037).clamp(22.0, 66.0).toDouble();
    Widget contents;
    if (compact) {
      contents = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          logo,
          const SizedBox(height: 16),
          address,
          const SizedBox(height: 8),
          social
        ],
      );
    } else if (layoutWidth < 825) {
      contents = Wrap(
        spacing: 24,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [logo, address, social],
      );
    } else {
      contents = Row(
        children: [
          logo,
          SizedBox(width: gap),
          Expanded(child: address),
          SizedBox(width: gap),
          social
        ],
      );
    }
    const rule = BorderSide(color: footerDivider);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: compact ? 8 : (width * .012).clamp(8.0, 22.0).toDouble(),
          vertical: compact ? 18 : (width * .01).clamp(12.0, 18.0).toDouble()),
      decoration: const BoxDecoration(border: Border(top: rule, bottom: rule)),
      child: contents,
    );
  }
}
