

class PaymentInfoModel {
  //  'method': _selectedPaymentMethod,
  //           'card_number': _cardNumberController.text,
  //           'expiry': _expiryController.text,
  //           'cvv': _cvvController.text,
  //           'card_holder': _cardHolderController.text,
  final String method;
  final String card_number;
  final DateTime expiry;
  final int cvv;
  final String card_holder;
  PaymentInfoModel({
    
    required this.card_number,
    required this.card_holder,
    required this.cvv,
    required this.expiry,
    required this.method
  });

  factory PaymentInfoModel.fromJson(Map<String, dynamic> json) {
    return PaymentInfoModel(
      method: json['method'],
      card_number: json['card_number'],
      expiry: DateTime.parse(json['expiry']),
      cvv: json['cvv'],
      card_holder: json['card_holder'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'method': method,
      'card_number': card_number,
      'expiry': expiry.toIso8601String(),
      'cvv': cvv,
      'card_holder': card_holder,
    };
  }

  PaymentInfoModel copyWith({
    String? method,
    String? card_number,
    DateTime? expiry,
    int? cvv,
    String? card_holder,
  }) {
    return PaymentInfoModel(
      method: method ?? this.method,
      card_number: card_number ?? this.card_number,
      expiry: expiry ?? this.expiry,
      cvv: cvv ?? this.cvv,
      card_holder: card_holder ?? this.card_holder,
    );
  }
}