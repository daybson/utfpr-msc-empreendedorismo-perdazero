import 'package:flutter/material.dart';
import 'register_selection_screen.dart';
import 'scanner_screen.dart';
import 'manual_registration_screen.dart';

enum RegisterStep { selection, scanner, manual }

class RegisterFlowWrapper extends StatefulWidget {
  final VoidCallback onFinishFlow;

  const RegisterFlowWrapper({
    super.key,
    required this.onFinishFlow,
  });

  @override
  State<RegisterFlowWrapper> createState() => _RegisterFlowWrapperState();
}

class _RegisterFlowWrapperState extends State<RegisterFlowWrapper> {
  RegisterStep _currentStep = RegisterStep.selection;
  Map<String, dynamic>? _scannedData;

  void _openScanner() {
    setState(() {
      _currentStep = RegisterStep.scanner;
    });
  }

  void _openManual([Map<String, dynamic>? data]) {
    setState(() {
      _scannedData = data;
      _currentStep = RegisterStep.manual;
    });
  }

  void _goBack() {
    setState(() {
      if (_currentStep == RegisterStep.manual || _currentStep == RegisterStep.scanner) {
        _currentStep = RegisterStep.selection;
      } else {
        widget.onFinishFlow();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentStep) {
      case RegisterStep.selection:
        return RegisterSelectionScreen(
          onOpenScanner: _openScanner,
          onOpenManual: () => _openManual(null),
          onBack: widget.onFinishFlow,
        );
      case RegisterStep.scanner:
        return ScannerScreen(
          onBack: _goBack,
          onScanCompleted: (data) => _openManual(data),
        );
      case RegisterStep.manual:
        return ManualRegistrationScreen(
          onBack: _goBack,
          initialProductName: _scannedData?['productName'],
          initialCategory: _scannedData?['category'],
          initialValidity: _scannedData?['validity'],
          initialQuantity: _scannedData?['quantity'],
        );
    }
  }
}
