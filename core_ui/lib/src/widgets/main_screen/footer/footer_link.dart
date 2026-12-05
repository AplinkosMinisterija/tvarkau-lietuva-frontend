import 'package:flutter/material.dart';

const footerInk = Color(0xFF102F24);
const footerGreen = Color(0xFF08452E);
const footerDivider = Color(0xFFC8CFCB);

TextStyle footerHeading(double width) => TextStyle(
      color: footerInk,
      fontSize: (width * .0198).clamp(24.0, 36.0).toDouble(),
      height: 1.14,
      letterSpacing: -.55,
      fontWeight: FontWeight.w700,
    );

class FooterLink extends StatelessWidget {
  const FooterLink({
    super.key,
    required this.label,
    required this.onTap,
    required this.fontSize,
    this.isLink = true,
  });

  final String label;
  final VoidCallback onTap;
  final double fontSize;
  final bool isLink;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 900;
    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1,
      child: Semantics(
        link: isLink,
        child: TextButton(
          onPressed: onTap,
          style: ButtonStyle(
            alignment: Alignment.centerLeft,
            padding: const WidgetStatePropertyAll(EdgeInsets.zero),
            minimumSize: WidgetStatePropertyAll(Size(0, mobile ? 44 : 32)),
            visualDensity: VisualDensity.standard,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: const WidgetStatePropertyAll(footerGreen),
            overlayColor: const WidgetStatePropertyAll(Colors.transparent),
            splashFactory: NoSplash.splashFactory,
            textStyle: WidgetStateProperty.resolveWith((states) {
              final underline = states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.focused);
              return TextStyle(
                fontSize: fontSize,
                height: 1.35,
                decoration:
                    underline ? TextDecoration.underline : TextDecoration.none,
              );
            }),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
