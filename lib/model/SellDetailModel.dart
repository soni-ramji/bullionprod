class Selldetailmodel {

   String? barcode;
   String? productname;
   double? weight;
   String? measure;
   double? prodpurity;
   double? sellper;
   double? sellkarat;
   double? finegold;
   double? finegoldkarat;
   double? goldrate;
   double? goldratekarat;
   double? goldamnt;
   double? goldamntkarat;
   double? labourpergm;
   double? labourpergmkarat;
   double? labouramnt;
   double? labouramntkarat;
   double? amntbefgst;
   double? amntbefgstkarat;
   double? gstper;
   double? gstamnt;
   double? gstamntkarat;
   double? finalamnt;
   double? finalamntkarat;
   double? returnpurity;
   double? returnpuritykarat;
   bool? ishallmark ;
   bool? ishuid;
   bool? iskarat;
   double? wastage;
   double? margin;
   String? commodity;

   Selldetailmodel({
    this.barcode,
    this.productname,
    this.weight,
    this.measure,
    this.prodpurity,
    this.sellper,
    this.sellkarat,
    this.finegold,
    this.finegoldkarat,
    this.goldrate,
    this.goldratekarat,
    this.goldamnt,
    this.goldamntkarat,
    this.labourpergm,
    this.labourpergmkarat,
    this.labouramnt,
    this.labouramntkarat,
    this.amntbefgst,
    this.amntbefgstkarat,
    this.gstper,
    this.gstamnt,
    this.gstamntkarat,
    this.finalamnt,
    this.finalamntkarat,
    this.returnpurity,
    this.returnpuritykarat,
     this.ishallmark ,
     this.ishuid ,
     this.iskarat ,
     this.wastage ,
     this.margin ,
     this.commodity
  });

   factory Selldetailmodel.fromJson(Map<String, dynamic> json) {
     return Selldetailmodel(
         barcode: json['barcode'],
         productname: json['productname'],
         weight: json['weight'],
         measure: json['measure'],
         prodpurity: json['prodpurity'],
         sellper: json['sellper'],
         sellkarat: json['sellkarat'],
         finegold: json['finegold'],
         finegoldkarat: json['finegoldkarat'],
         goldrate: json['goldrate'],
         goldratekarat: json['goldratekarat'],
         goldamnt: json['goldamnt'],
         goldamntkarat: json['goldamntkarat'],
         labourpergm: json['labourpergm'],
         labourpergmkarat: json['labourpergmkarat'],
         labouramnt: json['labouramnt'],
         labouramntkarat: json['labouramntkarat'],
         amntbefgst: json['amntbefgst'],
         amntbefgstkarat: json['amntbefgstkarat'],
         gstper: json['gstper'],
         gstamnt: json['gstamnt'],
         gstamntkarat: json['gstamntkarat'],
         finalamnt: json['finalamnt'],
         finalamntkarat: json['finalamntkarat'],
         returnpurity: json['returnpurity'],
         returnpuritykarat: json['returnpuritykarat'],
         ishallmark: json['ishallmark'],
         ishuid: json['ishuid'],
         iskarat: json['iskarat'],
         wastage: json['wastage'],
         margin: json['margin'],
         commodity: json['commodity']
     );
   }

   Map<String, dynamic> toJson() {
     return {
       'barcode': barcode,
       'productname': productname,
       'weight': weight,
       'measure': measure,
       'prodpurity': prodpurity,
       'sellper': sellper,
       'sellkarat': sellkarat,
       'finegold': finegold,
       'finegoldkarat': finegoldkarat,
       'goldrate': goldrate,
       'goldratekarat': goldratekarat,
       'goldamnt': goldamnt,
       'goldamntkarat': goldamntkarat,
       'labourpergm': labourpergm,
       'labourpergmkarat': labourpergmkarat,
       'labouramnt': labouramnt,
       'labouramntkarat': labouramntkarat,
       'amntbefgst': amntbefgst,
       'amntbefgstkarat': amntbefgstkarat,
       'gstper': gstper,
       'gstamnt': gstamnt,
       'gstamntkarat': gstamntkarat,
       'finalamnt': finalamnt,
       'finalamntkarat': finalamntkarat,
       'returnpurity': returnpurity,
       'returnpuritykarat': returnpuritykarat,
       'ishallmark': ishallmark,
       'ishuid': ishuid,
       'iskarat': iskarat,
       'wastage': wastage,
       'margin': margin,
       'commodity': commodity
     };
   }
}