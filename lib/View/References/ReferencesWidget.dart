import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferencesWidget extends StatelessWidget {
  const ReferencesWidget({super.key});

  Widget _buildReferenceItem(BuildContext context, String shortText, String fullText, Map<String, String> links) {
    bool expanded = false;
    return StatefulBuilder(
      builder: (context, setState) {
        // Funzione per creare un testo con link cliccabili
        TextSpan _linkifyText(String text) {
          List<InlineSpan> children = [];
          int startIndex = 0;

          links.forEach((paper, url) {
            final paperIndex = text.indexOf(paper, startIndex);
            if (paperIndex != -1) {
              if (paperIndex > startIndex) {
                children.add(TextSpan(
                  text: text.substring(startIndex, paperIndex),
                  style: const TextStyle(color: Colors.black),
                ));
              }
              children.add(
                TextSpan(
                  text: paper,
                  style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () async {
                      if (await canLaunch(url)) {
                        await launch(url);
                      } else {
                        throw 'Could not launch $url';
                      }
                    },
                ),
              );
              startIndex = paperIndex + paper.length;
            }
          });

          if (startIndex < text.length) {
            children.add(TextSpan(
              text: text.substring(startIndex),
              style: const TextStyle(color: Colors.black),
            ));
          }

          return TextSpan(children: children);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              expanded ? _linkifyText(fullText) : _linkifyText(shortText + '...'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  expanded = !expanded;
                });
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.green,
              ),
              child: Text(expanded ? 'Reduce' : 'Read more'),
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.all(0),
      contentPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      content: SingleChildScrollView(  // Aggiungi SingleChildScrollView
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.library_books,
              color: Colors.green,
              size: 40.0,
            ),
            const SizedBox(height: 8),
            const Text(
              'References',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20.0,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildReferenceItem(
                    context,
                    'The R factor method (Paper 1) in some cases has led to an excessive myopic post-surgical error.',
                    'The R factor method (Paper 1) in some cases has led to an '
                        'excessive myopic post-surgical error. To overcome this '
                        'problem Prof. Rosa et al. developed a new method, '
                        'identified as ALxK, that was supposed to be used with '
                        'history based methods, when the patients’ clinical '
                        'history was unknown. In 2010 it was published Paper 2 '
                        'and it was demonstrated that in patients that underwent'
                        ' refractive surgery, with results close to emmetropia, '
                        '(post Laser Vision Correction: ± 0.5 D) the mean product '
                        'between axial length (AL) and mean Keratometry  (K) '
                        'was 1005.91 ± 25.88. Thus, 95% (mean ± SD) were in the '
                        'range between 954 and 1058, meaning that there was a 95% '
                        'possibility that in this range patients were near full '
                        'correction.  On these bases, The postoperative laser vision '
                        'correction refractive error was related to the AL x K. '
                        'The following regression formula was obtained to calculate '
                        'the amount of refractive error independent of cataract onset '
                        'Refractive error (R1): -0.0157x(ALxK)+16:437. In this '
                        'paper it was demonstrated on a sample of 25 patients '
                        'that using R Factor aiming with this correcting factor '
                        'when ALxK>1060 was better, finding a correlation '
                        'between the post- refractive surgery under-correction '
                        'and the post-cataract myopic error.',
                    {
                      'Paper 1': 'https://journals.healio.com/doi/abs/10.3928/1081-597X-20021101-09',
                      'Paper 2': 'https://www.sciencedirect.com/science/article/abs/pii/S0886335010012897',
                    },
                  ),
                  _buildReferenceItem(
                    context,
                    'In 2020, Paper 3 proposed an update to the R Factor, called the Advanced Lens Measurement Approach (ALMA).',
                    'In 2020 it was published Paper 3 where it was proposed the '
                        'update of R Factor, called Advanced Lens Measurement '
                        'Approach (ALMA). This approach is a mixed theoretical–regression '
                        'method, based on the SRK-T formula, structured as follows:\n'
                        '• Eyes with ALxK<1060—classical R Factor application;\n'
                        '• Eyes with ALxK>1060— application R factor modified '
                        'according to ALxK --> R factor aiming R1 to achieve'
                        ' emmetropia. ALMA was analyzed in 92 post refractive '
                        'surgery and it was superior to R Factor both with and '
                        'without performing constant optimization through zeroing '
                        'out the mean errors.',
                    {
                      'Paper 3': 'https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0237990',
                    },
                  ),
                  _buildReferenceItem(
                    context,
                    'In 2023, Paper 4 compared the ALMA method with six other no-history methods requiring only K and AL to function.',
                    'In 2023, in Paper 4, ALMA method was compared with other '
                        ' 6 no-history methods that required only K and AL to '
                        'work. We analyzed which formulas could provide better '
                        'results in different ranges of the following parameters:\n'
                        '  - K.\n'
                        '  - AL.\n'
                        '  - AL/K ratio.\n'
                        'On this basis, a multi-formula approach,'
                        ' based on different K readings and AL measurements both '
                        'utilizing manufacturers’ suggested A-constant and modified'
                        ' A-constant through zeroing-out the mean errors has been proposed.'
                        ' In case more than one formula is suggested, AL/K could'
                        ' clarify which should be preferred. If the AL/K is also '
                        'inconclusive, the average between the two IOL power values'
                        ' could be utilized.',
                    {
                      'Paper 4': 'https://www.mdpi.com/2077-0383/12/8/2890',
                    },
                  ),
                  _buildReferenceItem(
                    context,
                    'In Paper 5, published in 2024, an additional improvement of ALMA was proposed by analyzing 160 eyes.',
                    'In Paper 5, published in 2024, an additional improvement of ALMA was suggested by analyzing 160 eyes. The ALMA method, in the absence of optimized constants by zeroing the mean error on a large patients database, should be used by subtracting 1.3 from the optimized ULIB constant available on the IOL Con platform.',
                    {
                      'Paper 5': 'https://www.mdpi.com/2077-0383/13/17/5186',
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Close',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
