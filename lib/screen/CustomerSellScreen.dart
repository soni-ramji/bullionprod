import 'package:bullionprod/environment.dart';
import 'package:bullionprod/main.dart';
import 'package:bullionprod/model/SellModel.dart';
import 'package:bullionprod/screen/SellDetailsScreen.dart';
import 'package:bullionprod/screen/bottombar.dart';
import 'package:bullionprod/service/APIServices.dart';
import 'package:bullionprod/widget/server_loading_overlay.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Customersellscreen extends StatefulWidget {
  const Customersellscreen({super.key});

  @override
  State<Customersellscreen> createState() => _CustomersellscreenState();
}

class _CustomersellscreenState extends State<Customersellscreen> {
  List<Sellmodel> allSellCustomer = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchCustomerSellData();
  }

  Future<void> fetchCustomerSellData() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      final apiService = ApiService();
      final custid = prefs.getInt(AppConfig.CUSTOMERID) ?? -1;
      final sellData = await apiService.getAllSaleCustomer(custid);

      if (!mounted) return;

      setState(() {
        allSellCustomer = sellData;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Unable to load your sell history.\n$error';
        isLoading = false;
      });
    }
  }

  String _formatAmount(dynamic value) {
    final amount = double.tryParse(value?.toString() ?? '') ?? 0.0;
    return '₹${amount.toStringAsFixed(2)}';
  }

  String _formatDateTime(String? value) {
    if (value == null || value.trim().isEmpty) return 'N/A';
    final parsedDate = DateTime.tryParse(value);
    if (parsedDate == null) return value;
    return DateFormat('dd-MM-yyyy').format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C4300),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Sell Item',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      bottomNavigationBar: const Bottombar(selectedIndex: 5),
      body: isLoading
          ? const ServerLoadingOverlay(message: 'Loading sell records...')
          : errorMessage != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(errorMessage!, textAlign: TextAlign.center),
              ),
            )
          : allSellCustomer.isEmpty
          ? const Center(
              child: Text(
                'No sell details found.',
                style: TextStyle(fontSize: 16, color: Colors.black87),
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
                      Expanded(child: _TableHeader('Date')),
                      Expanded(child: _TableHeader('S | E')),
                      // Expanded(child: _TableHeader('Gold')),
                      // Expanded(child: _TableHeader('Silver')),
                      Expanded(child: _TableHeader('Total')),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 18),
                    itemCount: allSellCustomer.length,
                    itemBuilder: (context, index) {
                      final sell = allSellCustomer[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CustomerSelldetailsscreen(
                                details: sell.sellItems ?? const [],
                              ),
                            ),
                          );
                        },
                        child: Container(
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
                            children: [
                              Expanded(
                                child: _TableValue(
                                  _formatDateTime(
                                    sell.crdateStr ??
                                        sell.crdate?.toIso8601String(),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: _TableValue(
                                  sell.id?.toString() ?? '-',
                                  bold: true,
                                  gold: true,
                                ),
                              ),
                              Expanded(
                                child: _TableValue(
                                  _formatAmount(sell.totalamnt),
                                  bold: true,
                                ),
                              ),
                            ],
                          ),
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

class _TableHeader extends StatelessWidget {
  const _TableHeader(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
      ),
    );
  }
}

class _TableValue extends StatelessWidget {
  const _TableValue(this.value, {this.bold = false, this.gold = false});

  final String value;
  final bool bold;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: gold ? const Color(0xFF806A18) : const Color(0xFF263238),
            fontSize: 12,
            height: 1.25,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
