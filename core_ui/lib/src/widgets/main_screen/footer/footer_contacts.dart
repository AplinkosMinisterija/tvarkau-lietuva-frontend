import 'package:core/core.dart';
import 'package:core/utils/url_launcher.dart';
import 'package:core_ui/src/widgets/main_screen/footer/footer_contacts_left.dart';
import 'package:core_ui/src/widgets/main_screen/footer/footer_contacts_right.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FooterContacts extends StatelessWidget {
  const FooterContacts({
    super.key,
    required this.width,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width * 0.3015,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              LaunchUrl().launch('https://aad.lrv.lt/');
            },
            child: SizedBox(
              width: width * 0.18,
              height: width * 0.0523,
              child: SvgPicture.asset('assets/svg/aad-logo-black.svg'),
            ),
          ),
          SizedBox(
            height: width * 0.0247,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FooterContactsLeft(width: width),
              FooterContactsRight(width: width),
            ],
          ),
        ],
      ),
    );
  }
}
