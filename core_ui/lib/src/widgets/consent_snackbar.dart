import 'dart:math' as math;

import 'package:core/utils/secure_storage_provider.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> showConsentSnackbar(
    BuildContext context, VoidCallback onPress, bool isMobile,
    {bool onlyShowIfNotSet = true}) async {
  final storage = SecureStorageProvider();
  if (onlyShowIfNotSet && await storage.getUserConsent() != null) return;
  if (!context.mounted) return;

  final screenWidth = MediaQuery.sizeOf(context).width;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    behavior: SnackBarBehavior.floating,
    width: math.min(1080.0, screenWidth - (isMobile ? 24 : 48)),
    backgroundColor: Colors.white,
    elevation: 5,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: const BorderSide(color: Color(0xFFC9D8D0)),
    ),
    padding: EdgeInsets.zero,
    duration: const Duration(seconds: 9999999),
    content: _CookieNotice(onAccept: () async {
      await storage.setUserConsent('all');
      if (context.mounted) onPress();
    }),
  ));
}

class _CookieNotice extends StatelessWidget {
  const _CookieNotice({required this.onAccept});

  final VoidCallback onAccept;

  static const green = Color(0xFF08452E);
  static final policy =
      Uri.parse('https://aad.lrv.lt/lt/slapuku-naudojimo-taisykles/');

  @override
  Widget build(BuildContext context) {
    final title = Semantics(
      header: true,
      child: const Text('Slapukų naudojimas',
          style: TextStyle(
              color: Color(0xFF102F24),
              fontSize: 18,
              fontWeight: FontWeight.w700,
              height: 1.24)),
    );
    const description = Text(
      'Šioje svetainėje naudojami slapukai. Paspausdami „Sutinku“ sutinkate su jų naudojimo taisyklėmis.',
      style: TextStyle(color: Color(0xFF35483F), fontSize: 15, height: 1.4),
    );
    final rules = Semantics(
      link: true,
      child: TextButton(
        onPressed: () => launchUrl(policy, webOnlyWindowName: '_blank'),
        style: TextButton.styleFrom(
          foregroundColor: green,
          padding: EdgeInsets.zero,
          alignment: Alignment.centerLeft,
          minimumSize: const Size(0, 40),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: const Text('Slapukų naudojimo taisyklės',
            semanticsLabel:
                'Aplinkos apsaugos departamento slapukų naudojimo taisyklės',
            style:
                TextStyle(fontSize: 14, decoration: TextDecoration.underline)),
      ),
    );
    final accept = FilledButton(
      onPressed: onAccept,
      style: FilledButton.styleFrom(
        backgroundColor: green,
        foregroundColor: Colors.white,
        minimumSize: const Size(108, 44),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
      child: const Text('Sutinku',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
    );
    return LayoutBuilder(builder: (context, constraints) {
      final textScale = MediaQuery.textScalerOf(context).scale(15) / 15;
      final compact = constraints.maxWidth / textScale < 720;
      if (compact) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: 5),
              description,
              const SizedBox(height: 8),
              Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 4,
                  children: [rules, accept]),
            ],
          ),
        );
      }
      return Padding(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 10),
        child: Row(children: [
          const DecoratedBox(
            decoration:
                BoxDecoration(color: Color(0xFFE8F3EC), shape: BoxShape.circle),
            child: Padding(
                padding: EdgeInsets.all(11),
                child: Icon(Icons.cookie_outlined, color: green, size: 23)),
          ),
          const SizedBox(width: 16),
          Expanded(
              child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [title, const SizedBox(height: 4), description, rules],
          )),
          const SizedBox(width: 24),
          accept,
        ]),
      );
    });
  }
}
