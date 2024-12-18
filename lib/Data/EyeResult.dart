class EyeResult{
  final double iolAlma;

  EyeResult({required this.iolAlma});
  
  double iolAlmaArrotondato() {
    int intero = iolAlma.floor(); // Parte intera inferiore
    double decimale = iolAlma - intero; // Parte decimale

    if (decimale < 0.25) {
      return intero.toDouble(); // Arrotonda all'intero precedente
    } else if (decimale < 0.75) {
      return intero + 0.5; // Arrotonda all'intero precedente + 0.5
    } else {
      return intero + 1.0; // Arrotonda all'intero successivo
    }
  }
}