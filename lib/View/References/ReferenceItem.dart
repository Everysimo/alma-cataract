import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferenceItem extends StatelessWidget{
  const ReferenceItem({super.key, required this.text, required this.url});

  final String text;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.link, color: Colors.green, size: 16),
        const SizedBox(width: 8),
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$text ',
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                ),
                TextSpan(
                  text: 'Read more',
                  style: const TextStyle(color: Colors.green, fontSize: 14),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () async {
                      // Usa launchUrl per aprire il link
                      final Uri _url = Uri.parse(url);
                      if (await canLaunchUrl(_url)) {
                        await launchUrl(_url); // Apre il link nel browser
                      } else {
                        // Mostra un errore se il link non è valido
                        throw 'Could not launch $url';
                      }
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

}