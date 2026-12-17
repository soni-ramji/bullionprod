import 'package:bullionprod/model/SellDetailModel.dart';
import 'package:flutter/material.dart';

class Selldetailsscreen extends StatefulWidget {
  const Selldetailsscreen({super.key, this.details = const []});

  final List<Selldetailmodel> details;

  @override
  State<Selldetailsscreen> createState() => _SelldetailsscreenState();
}

class _SelldetailsscreenState extends State<Selldetailsscreen> {
  String _formatAmount(dynamic value) {
    final amount = double.tryParse(value?.toString() ?? '') ?? 0.0;
    return '${amount.toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final details = widget.details;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C4300),
        foregroundColor: Colors.white,
        title: const Text('Sell Details'),
      ),
      body: details.isEmpty
          ? const Center(
              child: Text(
                'No item details available for this sell.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE8DDBD)),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columnSpacing: 18,
                    headingRowColor: WidgetStateColor.resolveWith(
                      (_) => const Color(0xFF5C4300),
                    ),
                    headingTextStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    columns: const [
                      DataColumn(label: Text('Item')),
                      DataColumn(label: Text('Wt')),
                      DataColumn(label: Text('Purity')),
                      DataColumn(label: Text('Amount')),
                    ],
                    rows: details
                        .map(
                          (item) => DataRow(
                            cells: [
                              DataCell(Text(item.productname ?? 'N/A')),
                              DataCell(Text('${item.weight ?? 0.0}')),
                              DataCell(Text('${item.sellper ?? 0.0}')),
                              DataCell(
                                Text(
                                  _formatAmount(
                                    item.finalamnt ??
                                        item.goldamnt ??
                                        item.amntbefgst,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
    );
  }
}
