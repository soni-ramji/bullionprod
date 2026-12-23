import 'dart:async';
import 'dart:convert';

import 'package:bullionprod/environment.dart';
import 'package:bullionprod/model/CommodityRateModel.dart';
import 'package:bullionprod/screen/bottombar.dart';
import 'package:bullionprod/service/APIServices.dart';
import 'package:bullionprod/widget/server_loading_overlay.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Commodityrate extends StatefulWidget {
  const Commodityrate({super.key});

  @override
  State<Commodityrate> createState() => _CommodityrateState();
}

class _CommodityrateState extends State<Commodityrate> {
  double gold24k = 0;
  double gold22k = 0;
  double gold18k = 0;
  double silverrate = 0;
  double _previousGold24k = 0;
  double _previousSilverRate = 0;
  bool _isLoading = true;
  bool _isFetchingRate = false;
  Timer? _timer;

  Color _getRateTrendColor(double currentRate, double previousRate) {
    if (previousRate <= 0) return const Color(0xFFD39743);
    if (currentRate < previousRate) return Colors.red;
    if (currentRate > previousRate) return Colors.green;
    return const Color(0xFFD39743);
  }

  @override
  void initState() {
    super.initState();
    unawaited(getCommodityRate());
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      getCommodityRate(showLoading: false);
    });
  }

  Future<void> getCommodityRate({bool showLoading = true}) async {
    if (_isFetchingRate) return;
    _isFetchingRate = true;
    String url = AppConfig.GET_COMMODITY_RATE;
    try {
      final prefs = await SharedPreferences.getInstance();
      final previousGoldRate = prefs.getDouble('last_gold_24k_rate') ?? 0.0;
      final previousSilverRate = prefs.getDouble('last_silver_rate') ?? 0.0;

      ApiService _apiService = ApiService();
      CommodityRateModel? commodityRateModel = await _apiService
          .getCommodityRate(showLoading: showLoading);

      final newGold24k = commodityRateModel?.goldsell ?? 0.0;
      final newGold22k = newGold24k * 22 / 24;
      final newGold18k = newGold24k * 18 / 24;
      final newSilverRate = commodityRateModel?.silversell ?? 0.0;

      if (!mounted) return;

      setState(() {
        _previousGold24k = previousGoldRate;
        _previousSilverRate = previousSilverRate;
        gold24k = newGold24k;
        gold22k = newGold22k;
        gold18k = newGold18k;
        silverrate = newSilverRate;
        _isLoading = false;
      });

      await prefs.setDouble('last_gold_24k_rate', newGold24k);
      await prefs.setDouble('last_silver_rate', newSilverRate);
    } catch (e) {
      print('Exception occurred: $e');
      if (mounted && _isLoading) {
        setState(() => _isLoading = false);
      }
    } finally {
      _isFetchingRate = false;
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF102D38);
    const gold = Color(0xFFD39743);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5C4300),
        foregroundColor: Colors.white,
        elevation: 2,
        title: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'THE TD',
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 16,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            Text(
              'JEWELS',
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 12,
                fontWeight: FontWeight.w300,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: const Bottombar(selectedIndex: 1),
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'TD JEWELLERY  ·  Gold Rate',
                        style: TextStyle(
                          color: gold,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.6,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Live gold rates',
                        style: TextStyle(
                          color: ink,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Choose the purity you want to compare.',
                        style: TextStyle(
                          color: ink.withOpacity(0.7),
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _GoldRateTile(
                  label: '24K Gold Rate',
                  value: '${gold24k.toStringAsFixed(2)}',
                  valueColor: _getRateTrendColor(gold24k, _previousGold24k),
                ),
                const Divider(height: 1),
                _GoldRateTile(
                  label: '22K Gold Rate',
                  value: '${gold22k.toStringAsFixed(2)}',
                  valueColor: _getRateTrendColor(gold22k, gold24k * 22 / 24),
                ),
                const Divider(height: 1),
                _GoldRateTile(
                  label: '18K Gold Rate',
                  value: '${gold18k.toStringAsFixed(2)}',
                  valueColor: _getRateTrendColor(gold18k, gold24k * 18 / 24),
                ),
                const SizedBox(height: 18),
                const Divider(height: 1),
                _GoldRateTile(
                  label: 'Silver Per Kg',
                  value: '${silverrate.toStringAsFixed(2)}',
                  valueColor: _getRateTrendColor(
                    silverrate,
                    _previousSilverRate,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5C4300).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF5C4300)),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Rates are indicative and may vary by design, weight, and market conditions.',
                          style: TextStyle(
                            color: Color(0xFF102D38),
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_isLoading)
            const Positioned.fill(
              child: ServerLoadingOverlay(message: 'Loading live rates...'),
            ),
        ],
      ),
    );
  }
}

class _GoldRateTile extends StatelessWidget {
  const _GoldRateTile({
    required this.label,
    required this.value,
    this.valueColor = const Color(0xFFD39743),
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          label,
          style: const TextStyle(
            color: Color(0xFF102D38),
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
