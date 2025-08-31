import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
class Order with _$Order {
  const factory Order({
    required String orderUid,
    required String trackNumber,
    String? entry,
    required Delivery delivery,
    required Payment payment,
    required List<Item> items,
    String? locale,
    String? internalSignature,
    String? customerId,
    String? deliveryService,
    String? shardKey,
    int? smId,
    required DateTime dateCreated,
    String? oofShard,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
class Delivery with _$Delivery {
  const factory Delivery({
    required String name,
    required String phone,
    required String zip,
    required String city,
    required String address,
    required String region,
    required String email,
  }) = _Delivery;

  factory Delivery.fromJson(Map<String, dynamic> json) =>
      _$DeliveryFromJson(json);
}

@freezed
class Payment with _$Payment {
  const factory Payment({
    required String transaction,
    required String requestId,
    required String currency,
    required String provider,
    required int amount,
    required int paymentDt,
    required String bank,
    required int deliveryCost,
    required int goodsTotal,
    required int customFee,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}

@freezed
class Item with _$Item {
  const factory Item({
    required int chrtId,
    required String trackNumber,
    required int price,
    required String rid,
    required String name,
    required int sale,
    required String size,
    required int totalPrice,
    required int nmId,
    required String brand,
    required int status,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
