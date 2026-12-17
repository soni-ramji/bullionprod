import 'package:bullionprod/model/SellDetailModel.dart';
import 'package:bullionprod/model/SellReturnModel.dart';

class Sellmodel {
  int? id;

  int? custid;

  String? customername;

  double? finegold;

  double? finesilver;
  double? labouramount;
  double? totalamnt;
  double? goldpaid;
  double? silverpaid;
  double? goldprice;
  double? silverprice;
  double? goldblnce;
  double? silverblnce;
  double? cashblnce;
  double? totalamountpaid;

  DateTime? crdate;
  DateTime? upddate;
  String? upby;
  String? crby;

  // formatted date/time string in dd-MM-yy HH:mm:ss
  String? crdateStr;

  List<Selldetailmodel>? sellItems;

  List<Sellreturnmodel>? sellReturnItems;

  String? comments;

  bool? isprint;

  Sellmodel({
    this.id,
    this.custid,
    this.customername,
    this.finegold,
    this.finesilver,
    this.labouramount,
    this.totalamnt,
    this.goldpaid,
    this.silverpaid,
    this.goldprice,
    this.silverprice,
    this.goldblnce,
    this.silverblnce,
    this.cashblnce,
    this.totalamountpaid,
    this.crdate,
    this.upddate,
    this.upby,
    this.crby,
    this.crdateStr,
    this.sellItems,
    this.sellReturnItems,
    this.comments,
    this.isprint,
  });

  factory Sellmodel.fromJson(Map<String, dynamic> json) {
    final sellItemsRaw =
        json['sellItems'] ??
        json['sellitems'] ??
        json['sellDetails'] ??
        json['selldetails'];
    final parsedSellItems = sellItemsRaw is List
        ? sellItemsRaw
              .map(
                (item) =>
                    Selldetailmodel.fromJson(Map<String, dynamic>.from(item)),
              )
              .toList()
        : <Selldetailmodel>[];

    return Sellmodel(
      id: json['id'],
      custid: json['custid'],
      customername: json['customername'],
      finegold: json['finegold'] is num
          ? (json['finegold'] as num).toDouble()
          : null,
      finesilver: json['finesilver'] is num
          ? (json['finesilver'] as num).toDouble()
          : null,
      labouramount: json['labouramount'] is num
          ? (json['labouramount'] as num).toDouble()
          : null,
      totalamnt: json['totalamnt'] is num
          ? (json['totalamnt'] as num).toDouble()
          : null,
      goldpaid: json['goldpaid'] is num
          ? (json['goldpaid'] as num).toDouble()
          : null,
      silverpaid: json['silverpaid'] is num
          ? (json['silverpaid'] as num).toDouble()
          : null,
      goldprice: json['goldprice'] is num
          ? (json['goldprice'] as num).toDouble()
          : null,
      silverprice: json['silverprice'] is num
          ? (json['silverprice'] as num).toDouble()
          : null,
      goldblnce: json['goldblnce'] is num
          ? (json['goldblnce'] as num).toDouble()
          : null,
      silverblnce: json['silverblnce'] is num
          ? (json['silverblnce'] as num).toDouble()
          : null,
      cashblnce: json['cashblnce'] is num
          ? (json['cashblnce'] as num).toDouble()
          : null,
      totalamountpaid: json['totalamountpaid'] is num
          ? (json['totalamountpaid'] as num).toDouble()
          : null,
      crdateStr: json['crdateStr'] ?? json['crdate'],
      crdate: DateTime.tryParse((json['crdate'] ?? '').toString()),
      upddate: DateTime.tryParse((json['upddate'] ?? '').toString()),
      upby: json['upby'],
      crby: json['crby'],
      comments: json['comments'],
      isprint: json['isprint'] ?? false,
      sellItems: parsedSellItems,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'custid': custid,
      'customername': customername,
      'finegold': finegold,
      'finesilver': finesilver,
      'labouramount': labouramount,
      'totalamnt': totalamnt,
      'goldpaid': goldpaid,
      'silverpaid': silverpaid,
      'goldprice': goldprice,
      'silverprice': silverprice,
      'goldblnce': goldblnce,
      'silverblnce': silverblnce,
      'cashblnce': cashblnce,
      'totalamountpaid': totalamountpaid,
      'crdateStr': crdateStr,
      'crdate': crdate?.toIso8601String(),
      'upddate': upddate?.toIso8601String(),
      'upby': upby,
      'crby': crby,
      'comments': comments,
      'isprint': isprint ?? false,
    };
  }
}
