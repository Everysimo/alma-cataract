import 'package:alma_calculator/Utility/ClassStructure/ViewModelWidget.dart';
import 'package:alma_calculator/ViewModel/CalculationTableViewModel.dart';
import 'package:flutter/material.dart';

import '../../../Data/TableRowData.dart';
import 'TableCellHeaderPowerTable.dart';
import 'TableCellPowerTable.dart';

class IOLPowerTable extends ViewModelWidget<CalculationTableViewModel> {
  const IOLPowerTable(
      {super.factory, super.key, required this.eyeName, this.modelName});

  final String eyeName;
  final String? modelName;

  @override
  Widget widgetToBuild(
      BuildContext context, CalculationTableViewModel viewModel) {
    // Restituisce la tabella con una riga di intestazione e le righe generate dinamicamente
    return Column(
      children: [
        Text(
          "IOL Power and Predicted Rx Table for $eyeName",
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        if (modelName != null) Text("Selected Model: $modelName"),
        const SizedBox(height: 16.0),
        Table(
          border: TableBorder.all(),
          columnWidths: const {
            0: FractionColumnWidth(0.5), // Colonna 1 prende metà dello spazio
            1: FractionColumnWidth(0.5), // Colonna 2 prende metà dello spazio
          },
          children: [
            const TableRow(
              children: [
                TableCellHeaderPowerTable(
                  text: 'IOL Power',
                ),
                TableCellHeaderPowerTable(
                  text: 'Predicted Rx',
                ),
              ],
            ),
            for (TableRowData data in viewModel.getTableData())
              TableRow(
                children: [
                  TableCellPowerTable(
                    isHighlighted: data.isHighlighted,
                    text: data.iolPower,
                  ),
                  TableCellPowerTable(
                    isHighlighted: data.isHighlighted,
                    text: data.predictedRx,
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}
