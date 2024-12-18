import 'dart:math' as math;


class CalculationData {
  final double al;
  final double k1;
  final double k2;
  final double targetRx;
  final double aConstant;
  final double iolAlma;

  CalculationData(
      this.k1, this.al, this.k2, this.targetRx, this.aConstant, this.iolAlma);

  String toPrintableString() {
    return "k1 = $k1\n"
        "al = $al\n"
        "k2 = $k2\n"
        "targetRx = $targetRx\n"
        "aConstant = $aConstant\n"
        "Alma = $iolAlma\n";
  }

  Map<String, double> toMap() {
    return <String, double>{
      "k1": k1,
      "al": al,
      "k2": k2,
      "targetRx": targetRx,
      "aConstant": aConstant,
      "Alma": iolAlma,
    };
  }

  double get alxk {
    double km = (k1 + k2) / 2;
    return al * km;
  }

  double get na {
    return 1.336;
  }

  double get ncml{
    return 0.333;
  }

  double get raggioRFactor{
    double km = (k1 + k2) / 2;
    double r = 337.5 / km;
    double fattoreCorrezione = 0.0276 * al + 0.3635;
    return r * fattoreCorrezione;

  }

  double get lopt{
    // Step 1: Calcoli intermedi
    double rethick = 0.65696 - (0.02029 * al);
    return al + rethick;
  }

  double get acdEstRFactor{
    double km = (k1 + k2) / 2;
    double r = 337.5 / km;
    double fattoreCorrezione = 0.0276 * al + 0.3635;
    double raggioRFactor = r * fattoreCorrezione;
    double lcor = (al > 24.2) ? (-3.446 + 1.716 * al - 0.0237 * al * al) : al;

    double acdCost = (0.62467 * aConstant) - 68.747;
    double offset = acdCost - 3.336;
    double kmrFactor = 337.5 / raggioRFactor;
    double cwRFactor = -5.41 + (0.58412 * lcor) + (0.098 * kmrFactor);
    double hRFactor = raggioRFactor -
        math.sqrt(
            (raggioRFactor * raggioRFactor) - ((cwRFactor * cwRFactor) / 4));
    return offset + hRFactor;
  }

}
