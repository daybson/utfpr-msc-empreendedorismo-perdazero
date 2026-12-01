import 'package:flutter/material.dart';

class ScannerScreen extends StatefulWidget {
  final VoidCallback? onBack;
  final ValueChanged<Map<String, dynamic>> onScanCompleted;

  const ScannerScreen({
    super.key,
    this.onBack,
    required this.onScanCompleted,
  });

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> with SingleTickerProviderStateMixin {
  bool _isValidadeMode = true; // true = Validade, false = Código
  bool _isFlashOn = false;
  late AnimationController _scanController;
  late Animation<double> _laserAnimation;

  @override
  void initState() {
    super.initState();

    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _laserAnimation = Tween<double>(begin: 0.05, end: 0.95).animate(
      CurvedAnimation(
        parent: _scanController,
        curve: Curves.easeInOut,
      ),
    );

    _scanController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _triggerScan();
      }
    });

    // Start scanning animation automatically when screen opens
    _scanController.forward();
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  void _triggerScan() {
    if (!mounted) return;

    final scannedData = {
      'productName': 'Iogurte Natural 170g',
      'category': 'Laticínios',
      'validity': '16/03/2027',
      'quantity': 8,
    };

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Código escaneado! Preenchendo produto...'),
        duration: Duration(seconds: 1),
        backgroundColor: Color(0xFF00B779),
      ),
    );

    widget.onScanCompleted(scannedData);
  }

  void _restartScan() {
    _scanController.reset();
    _scanController.forward();
  }

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00B779);
    const darkBg = Color(0xFF0D1829);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: Row(
                children: [
                  InkWell(
                    onTap: widget.onBack ?? () {},
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Color(0xFF1E293B),
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'Scanear',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                ],
              ),
            ),

            // Camera Viewfinder Box
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: darkBg,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    children: [
                      // Top Mode Toggle & Flash Button
                      Positioned(
                        top: 20,
                        left: 20,
                        right: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Segmented Switch [Validade | Código]
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E2B3E),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      setState(() => _isValidadeMode = true);
                                      _restartScan();
                                    },
                                    borderRadius: BorderRadius.circular(16),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: _isValidadeMode ? primaryGreen : Colors.transparent,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        'Validade',
                                        style: TextStyle(
                                          color: _isValidadeMode ? Colors.white : const Color(0xFF94A3B8),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      setState(() => _isValidadeMode = false);
                                      _restartScan();
                                    },
                                    borderRadius: BorderRadius.circular(16),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: !_isValidadeMode ? primaryGreen : Colors.transparent,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Text(
                                        'Código',
                                        style: TextStyle(
                                          color: !_isValidadeMode ? Colors.white : const Color(0xFF94A3B8),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Flash Button
                            IconButton(
                              onPressed: () => setState(() => _isFlashOn = !_isFlashOn),
                              icon: Icon(
                                _isFlashOn ? Icons.flash_on : Icons.flash_on_outlined,
                                color: _isFlashOn ? Colors.amber : Colors.white,
                              ),
                              style: IconButton.styleFrom(
                                backgroundColor: const Color(0xFF1E2B3E),
                                padding: const EdgeInsets.all(12),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Camera Reticle Framing Overlay with Real Barcode Asset & Animated Laser Line
                      Center(
                        child: Container(
                          width: 260,
                          height: 260,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.transparent),
                          ),
                          child: Stack(
                            children: [
                              // Real Barcode Image Asset in Reticle Center
                              Center(
                                child: Container(
                                  width: 210,
                                  height: 140,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.25),
                                        blurRadius: 12,
                                      ),
                                    ],
                                  ),
                                  child: Image.asset(
                                    'assets/codigobarras.png',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              // Green Reticle Corners
                              Align(
                                alignment: Alignment.topLeft,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: primaryGreen, width: 4),
                                      left: BorderSide(color: primaryGreen, width: 4),
                                    ),
                                    borderRadius: BorderRadius.only(topLeft: Radius.circular(12)),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: primaryGreen, width: 4),
                                      right: BorderSide(color: primaryGreen, width: 4),
                                    ),
                                    borderRadius: BorderRadius.only(topRight: Radius.circular(12)),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: primaryGreen, width: 4),
                                      left: BorderSide(color: primaryGreen, width: 4),
                                    ),
                                    borderRadius: BorderRadius.only(bottomLeft: Radius.circular(12)),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(color: primaryGreen, width: 4),
                                      right: BorderSide(color: primaryGreen, width: 4),
                                    ),
                                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(12)),
                                  ),
                                ),
                              ),

                              // Animated Green Scan Laser Line Sweeping Top to Bottom
                              AnimatedBuilder(
                                animation: _laserAnimation,
                                builder: (context, child) {
                                  return Align(
                                    alignment: Alignment(0, (_laserAnimation.value * 2) - 1),
                                    child: Container(
                                      height: 3,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: primaryGreen,
                                        boxShadow: [
                                          BoxShadow(
                                            color: primaryGreen.withValues(alpha: 0.9),
                                            blurRadius: 10,
                                            spreadRadius: 3,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Instructions Text
                      Positioned(
                        bottom: 90,
                        left: 32,
                        right: 32,
                        child: Text(
                          _isValidadeMode
                              ? 'Enquadre a data de validade ou o código de barras dentro da moldura'
                              : 'Enquadre o código de barras dentro da moldura',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            height: 1.4,
                          ),
                        ),
                      ),

                      // Capture Button at Bottom Center
                      Positioned(
                        bottom: 20,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: InkWell(
                            onTap: _triggerScan,
                            borderRadius: BorderRadius.circular(36),
                            child: Container(
                              width: 72,
                              height: 72,
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color(0xFF1E2B3E),
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: primaryGreen,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
