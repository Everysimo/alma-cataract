
import 'dart:math' as math;


class AlmaCalculator {
  //----------CALCOLO FORMULA IOL-----------//
  static double calculateIOL(double al, k1, k2, targetRx, costanteA) {
    // Step 1: Calcoli intermedi
    double km = (k1 + k2) / 2;
    double r = 337.5 / km;
    double alxk = al * km;
    double fattoreCorrezione = 0.0276 * al + 0.3635;
    double raggioRFactor = r * fattoreCorrezione;
    double lcor = (al > 24.2) ? (-3.446 + 1.716 * al - 0.0237 * al * al) : al;
    double rethick = 0.65696 - (0.02029 * al);
    double na = 1.336;
    double ncml = 0.333;
    double lopt = al + rethick;
    double refXAlK = -((-0.0157 * al * km) + 16.437);

    // Step 2: Calcoli ACD est (RFactor)
    double acdCost = (0.62467 * costanteA) - 68.747;
    double offset = acdCost - 3.336;
    double kmrFactor = 337.5 / raggioRFactor;
    double cwRFactor = -5.41 + (0.58412 * lcor) + (0.098 * kmrFactor);
    double hRFactor = raggioRFactor -
        math.sqrt(
            (raggioRFactor * raggioRFactor) - ((cwRFactor * cwRFactor) / 4));
    double acdEstRFactor = offset + hRFactor;

    // Step 3: Calcolo delle IOL
    double iolAlmaFinale = calcolaIOLAlma(
        alxk, refXAlK, targetRx, na, raggioRFactor, ncml, lopt, acdEstRFactor);

    // Formatta predictedRx con due decimali
    String formattediolAlmaFinale = iolAlmaFinale.toStringAsFixed(2);

    // Se vuoi usare il valore come numero con due decimali invece di una stringa, puoi fare il parsing
    iolAlmaFinale = double.parse(formattediolAlmaFinale);
    return iolAlmaFinale;



  }

  static double calcolaIOLAlma(double alxk, double refXAlK, double targetRx, double na,
      double raggioRFactor, double ncml, double lopt, double acdEstRFactor) {
    if (alxk < 1060) {
      return calcolaIolAlmaFinale(
          targetRx, na, raggioRFactor, ncml, lopt, acdEstRFactor);
    } else {
      return calcolaIolAlmaFinaleAlXK(
          targetRx, refXAlK, na, raggioRFactor, ncml, lopt, acdEstRFactor);
    }
  }

  static double calcolaIolAlmaFinale(double refRFactor, double na,
      double raggioRFactor, double ncml, double lopt, double acdEstRFactor) {
    // Calcolo del numeratore
    double numeratore = 1000 *
        na *
        (-12 * lopt * ncml * refRFactor +
            1000 * lopt * ncml +
            lopt * raggioRFactor * refRFactor +
            12 * na * raggioRFactor * refRFactor -
            1000 * na * raggioRFactor);

    // Calcolo del denominatore
    double denominatore = 12 * math.pow(acdEstRFactor, 2) * ncml * refRFactor -
        1000 * math.pow(acdEstRFactor, 2) * ncml -
        math.pow(acdEstRFactor, 2) * raggioRFactor * refRFactor -
        12 * acdEstRFactor * lopt * ncml * refRFactor +
        1000 * acdEstRFactor * lopt * ncml +
        acdEstRFactor * lopt * raggioRFactor * refRFactor -
        12 * acdEstRFactor * na * raggioRFactor * refRFactor +
        1000 * acdEstRFactor * na * raggioRFactor +
        12 * lopt * na * raggioRFactor * refRFactor -
        1000 * lopt * na * raggioRFactor;

    // Calcolo del valore finale di IOL Alma
    return numeratore / denominatore;
  }

  static double calcolaIolAlmaFinaleAlXK(double ref_ALXK, double ref_x_ALXK, double na,
      double raggioRFactor, double ncml, double lopt, double acdEstRFactor) {
    // Calcolo del numeratore
    double numeratore = 1000 *
        na *
        (-12 * lopt * ncml * (ref_ALXK + ref_x_ALXK) +
            1000 * lopt * ncml +
            lopt * raggioRFactor * (ref_ALXK + ref_x_ALXK) +
            12 * na * raggioRFactor * (ref_ALXK + ref_x_ALXK) -
            1000 * na * raggioRFactor);

    // Calcolo del denominatore
    double denominatore = 12 *
            math.pow(acdEstRFactor, 2) *
            ncml *
            (ref_ALXK + ref_x_ALXK) -
        1000 * math.pow(acdEstRFactor, 2) * ncml -
        math.pow(acdEstRFactor, 2) * raggioRFactor * (ref_ALXK + ref_x_ALXK) -
        12 * acdEstRFactor * lopt * ncml * (ref_ALXK + ref_x_ALXK) +
        1000 * acdEstRFactor * lopt * ncml +
        acdEstRFactor * lopt * raggioRFactor * (ref_ALXK + ref_x_ALXK) -
        12 * acdEstRFactor * na * raggioRFactor * (ref_ALXK + ref_x_ALXK) +
        1000 * acdEstRFactor * na * raggioRFactor +
        12 * lopt * na * raggioRFactor * (ref_ALXK + ref_x_ALXK) -
        1000 * lopt * na * raggioRFactor;

    // Calcolo del valore finale di IOL Alma
    return numeratore / denominatore;
  }

  static double arrotondaIolAlma(double valore) {
    int intero = valore.floor(); // Parte intera inferiore
    double decimale = valore - intero; // Parte decimale

    if (decimale < 0.25) {
      return intero.toDouble(); // Arrotonda all'intero precedente
    } else if (decimale < 0.75) {
      return intero + 0.5; // Arrotonda all'intero precedente + 0.5
    } else {
      return intero + 1.0; // Arrotonda all'intero successivo
    }
  }

  static double calculateRefAlma(double iolAlmaFinale, double alxk, double na, double ncml, double raggioRFactor, double lopt, double acdEstRFactor) {
    // CALCOLO REF R FACTOR
    double numeratoreREFRFactor = (1000 * na * ((na * raggioRFactor) - (ncml * lopt)) - (iolAlmaFinale * (lopt - acdEstRFactor) * ((na * raggioRFactor) - (ncml * acdEstRFactor))));

    double denominatoreREFRFactore = (na * (12 * ((na * raggioRFactor) - (ncml * lopt)) + (lopt * raggioRFactor))
        - 0.001 * iolAlmaFinale * (lopt - acdEstRFactor) * (12 * ((na * raggioRFactor) - (ncml * acdEstRFactor)) + (acdEstRFactor * raggioRFactor)));

    double refRFactor = numeratoreREFRFactor / denominatoreREFRFactore;

    // CALCOLO ref_x_ALXK
    double ref_x_ALXK = -((-0.0157 * alxk) + 16.437);

    // CALCOLO REF ALxK
    double ref_ALXK = refRFactor - ref_x_ALXK;

    // CALCOLO REF ALMA
    return (alxk < 1060) ? refRFactor : ref_ALXK;
  }
//----------FINE CALCOLO FORMULA IOL-----------//
}


