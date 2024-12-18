import 'package:alma_calculator/Data/CalculationData.dart';

import '../Data/TableRowData.dart';
import 'AlmaCalculator.dart';

class TableDataCreator{
  static List<TableRowData> createTableRows(CalculationData calculationData)
  {
    List<TableRowData> result = List<TableRowData>.empty(growable: true);
    double roundedIolAlma = AlmaCalculator.arrotondaIolAlma(calculationData.iolAlma);
    for (double i = -2.0; i <= 2.0; i += 0.5) {

      double iolPower = roundedIolAlma + i;

      // Calcola Predicted Rx usando il valore di refAlma (come nel calcolo di JavaScript)
      double predictedRx = AlmaCalculator.calculateRefAlma(iolPower, calculationData.alxk, calculationData.na, calculationData.ncml, calculationData.raggioRFactor, calculationData.lopt, calculationData.acdEstRFactor);

      // Verifica se il valore di IOL Power è uguale al valore arrotondato (da evidenziare)
      bool isHighlighted =
          iolPower == roundedIolAlma;
      result.add(TableRowData(iolPower.toStringAsFixed(1),
          predictedRx.toStringAsFixed(2), isHighlighted));
    }
    return result;
  }
}