class Sellreturnmodel {

   int? id;
   int? sellid;
   String? prodname;
   double? weight;
   double? returnper;
   double? fine;
   double? commodityrate;
   String? commodity;
   double? amount;
   int? custid;

   Sellreturnmodel({
    this.id,
    this.sellid,
    this.prodname,
    this.weight,
    this.returnper,
    this.fine,
    this.commodityrate,
    this.commodity,
    this.amount,
    this.custid
  });

   factory Sellreturnmodel.fromJson(Map<String, dynamic> json) {
     return Sellreturnmodel(
         id: json['id'],
         sellid: json['sellid'],
         prodname: json['prodname'],
         weight: json['weight'],
         returnper: json['returnper'],
         fine: json['fine'],
         commodityrate: json['commodityrate'],
         commodity: json['commodity'],
         amount: json['amount'],
         custid: json['custid']
     );
   }

   Map<String, dynamic> toJson() {
     return {
       'id': id,
       'sellid': sellid,
       'prodname': prodname,
       'weight': weight,
       'returnper': returnper,
       'fine': fine,
       'commodityrate': commodityrate,
       'commodity': commodity,
       'amount': amount,
       'custid': custid
     };
   }
}