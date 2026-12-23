import 'package:flutter/material.dart';

class ServerLoadingOverlay extends StatelessWidget {
  const ServerLoadingOverlay({
    super.key,
    this.message = 'Loading jewellery collections...',
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xDDF8F2E8),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE8D9B7)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFFFF8EA),
                      ),
                    ),
                    const SizedBox(
                      width: 58,
                      height: 58,
                      child: CircularProgressIndicator(
                        strokeWidth: 3.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF8A6A12),
                        ),
                        backgroundColor: Color(0xFFEADFC8),
                      ),
                    ),
                    const Icon(
                      Icons.diamond_outlined,
                      color: Color(0xFF5C4300),
                      size: 27,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Preparing your experience',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF3D321A),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Color(0xFF837A68), fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
