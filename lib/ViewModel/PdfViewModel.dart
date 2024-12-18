import 'package:alma_calculator/Model/EyeFormModel.dart';
import 'package:alma_calculator/Model/PatientFormModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModel.dart';
import 'package:alma_calculator/Utility/ClassStructure/ViewModelFactory.dart';
import 'package:alma_calculator/Utility/FileSaver/FileSaver.dart';
import 'package:alma_calculator/Utility/PDFGenerator.dart';

class PdfViewModel extends ViewModel{
  final EyeFormModel leftEyeModel;
  final EyeFormModel rightEyeModel;
  final PatientFormModel patientFormModel;
  final PDFGenerator pdfGenerator;
  final FileSaver fileSaver;

  PdfViewModel(this.leftEyeModel, this.rightEyeModel, this.pdfGenerator, this.patientFormModel, this.fileSaver);

  bool isPdfGenerable()
  {
    return leftEyeModel.calculationData.value != null || rightEyeModel.calculationData.value != null;
  }

  Future<void> generatePdf()
  async {
    var pdfData = await pdfGenerator.generatePDF(patientFormModel.patientName.value, patientFormModel.dateOfBirth.value, leftEyeModel.calculationData.value, rightEyeModel.calculationData.value);
    fileSaver.saveFile(pdfData);
  }

  @override
  void dispose() {

  }

}

class PdfViewModelFactory extends ViewModelFactory<PdfViewModel>{
  final EyeFormModel leftEyeModel;
  final EyeFormModel rightEyeModel;
  final PatientFormModel patientFormModel;
  final PDFGenerator pdfGenerator;
  final FileSaver fileSaver;

  PdfViewModelFactory(this.leftEyeModel, this.rightEyeModel, this.patientFormModel, this.pdfGenerator, this.fileSaver);

  @override
  PdfViewModel createViewModel() {
    return PdfViewModel(leftEyeModel, rightEyeModel,pdfGenerator,patientFormModel,fileSaver);

  }

}