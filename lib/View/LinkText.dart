import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkText extends StatelessWidget {
  final Text child;
  final String url;

  const LinkText({super.key, required this.child, required this.url});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // Usa launchUrl per aprire il link
        final Uri _url = Uri.parse(url);
        if (await canLaunchUrl(_url)) {
          await launchUrl(_url); // Apre il link nel browser
        } else {
          // Mostra un errore se il link non è valido
          throw 'Could not launch $url';
        }
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: child,
      ),
    );
  }
}
