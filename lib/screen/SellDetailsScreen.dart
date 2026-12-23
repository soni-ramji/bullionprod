import 'package:bullionprod/model/SellDetailModel.dart';
import 'package:bullionprod/screen/bottombar.dart';
import 'package:flutter/material.dart';

class CustomerSelldetailsscreen extends StatefulWidget {
  const CustomerSelldetailsscreen({super.key, this.details = const []});

  final List<Selldetailmodel> details;

  @override
  State<CustomerSelldetailsscreen> createState() =>
      _CustomerSelldetailsscreenState();
}

class _CustomerSelldetailsscreenState extends State<CustomerSelldetailsscreen> {
  String _formatAmount(dynamic value) {
    final amount = double.tryParse(value?.toString() ?? '') ?? 0.0;
    return '₹${amount.toStringAsFixed(2)}';
  }

  String _formatNumber(dynamic value) {
    final number = double.tryParse(value?.toString() ?? '') ?? 0.0;
    return number.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final details = widget.details;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C4300),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Sell Details',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      bottomNavigationBar: const Bottombar(selectedIndex: 5),
      body: details.isEmpty
          ? const Center(
              child: Text(
                'No item details available for this sell.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5C4300), Color(0xFF806A18)],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A000000),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: _DetailHeader('Item', alignLeft: true),
                      ),
                      Expanded(child: _DetailHeader('Commodity')),
                      Expanded(child: _DetailHeader('Weight(gm)')),
                      // Expanded(child: _DetailHeader('Purity')),
                      Expanded(child: _DetailHeader('Return')),
                      Expanded(child: _DetailHeader('Amount')),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 18),
                    itemCount: details.length,
                    itemBuilder: (context, index) {
                      final item = details[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: const Color(0xFFE8DFC9)),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x140F3A00),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Text(
                                  item.productname?.trim().isNotEmpty == true
                                      ? item.productname!
                                      : 'N/A',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFF806A18),
                                    fontSize: 12,
                                    height: 1.25,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: _DetailValue(
                                item.commodity?.trim().isNotEmpty == true
                                    ? item.commodity!
                                    : 'N/A',
                              ),
                            ),
                            Expanded(
                              child: _DetailValue(_formatNumber(item.weight)),
                            ),
                            // Expanded(
                            //   child: _DetailValue(_formatWeight(item.sellper)),
                            // ),
                            Expanded(
                              child: _DetailValue(
                                _formatNumber(item.returnpurity),
                              ),
                            ),
                            Expanded(
                              child: _DetailValue(
                                _formatAmount(
                                  item.finalamnt ??
                                      item.goldamnt ??
                                      item.amntbefgst,
                                ),
                                bold: true,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _DetailHeader extends StatelessWidget {
  const _DetailHeader(this.label, {this.alignLeft = false});

  final String label;
  final bool alignLeft;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: alignLeft ? 4 : 2),
      child: Text(
        label,
        textAlign: alignLeft ? TextAlign.left : TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}

class _DetailValue extends StatelessWidget {
  const _DetailValue(this.value, {this.bold = false});

  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF263238),
            fontSize: 12,
            height: 1.25,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
