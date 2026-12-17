import 'package:bullionprod/environment.dart';
import 'package:bullionprod/main.dart';
import 'package:bullionprod/model/SellModel.dart';
import 'package:bullionprod/screen/SellDetailsScreen.dart';
import 'package:bullionprod/service/APIServices.dart';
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
    return '₹' + amount.toStringAsFixed(2);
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
      body: isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Color(0xFF5C4300)),
                  SizedBox(height: 12),
                  Text('Loading sell records...'),
                ],
              ),
            )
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
                  color: const Color(0xFF5C4300),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: const Row(
                    children: [
                      Expanded(
                        child: Text(
                          'S | E',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Gold',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Silver',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Total ₹',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Date',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(8),
                    itemCount: allSellCustomer.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final sell = allSellCustomer[index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => Selldetailsscreen(
                                details: sell.sellItems ?? const [],
                              ),
                            ),
                          );
                        },
                        child: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  sell.id?.toString() ?? '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Expanded(child: Text('${sell.finegold ?? 0.0}')),
                              Expanded(
                                child: Text('${sell.finesilver ?? 0.0}'),
                              ),
                              Expanded(
                                child: Text(_formatAmount(sell.totalamnt)),
                              ),
                              Expanded(
                                child: Text(
                                  _formatDateTime(
                                    sell.crdateStr ??
                                        sell.crdate?.toIso8601String(),
                                  ),
                                  style: const TextStyle(fontSize: 12),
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
