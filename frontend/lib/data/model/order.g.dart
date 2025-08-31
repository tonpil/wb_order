// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
  orderUid: json['order_uid'] as String,
  trackNumber: json['track_number'] as String,
  entry: json['entry'] as String?,
  delivery: Delivery.fromJson(json['delivery'] as Map<String, dynamic>),
  payment: Payment.fromJson(json['payment'] as Map<String, dynamic>),
  items:
      (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
  locale: json['locale'] as String?,
  internalSignature: json['internal_signature'] as String?,
  customerId: json['customer_id'] as String?,
  deliveryService: json['delivery_service'] as String?,
  shardKey: json['shard_key'] as String?,
  smId: (json['sm_id'] as num?)?.toInt(),
  dateCreated: DateTime.parse(json['date_created'] as String),
  oofShard: json['oof_shard'] as String?,
);

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'order_uid': instance.orderUid,
      'track_number': instance.trackNumber,
      'entry': instance.entry,
      'delivery': instance.delivery,
      'payment': instance.payment,
      'items': instance.items,
      'locale': instance.locale,
      'internal_signature': instance.internalSignature,
      'customer_id': instance.customerId,
      'delivery_service': instance.deliveryService,
      'shard_key': instance.shardKey,
      'sm_id': instance.smId,
      'date_created': instance.dateCreated.toIso8601String(),
      'oof_shard': instance.oofShard,
    };

_$DeliveryImpl _$$DeliveryImplFromJson(Map<String, dynamic> json) =>
    _$DeliveryImpl(
      name: json['name'] as String,
      phone: json['phone'] as String,
      zip: json['zip'] as String,
      city: json['city'] as String,
      address: json['address'] as String,
      region: json['region'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$$DeliveryImplToJson(_$DeliveryImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'zip': instance.zip,
      'city': instance.city,
      'address': instance.address,
      'region': instance.region,
      'email': instance.email,
    };

_$PaymentImpl _$$PaymentImplFromJson(Map<String, dynamic> json) =>
    _$PaymentImpl(
      transaction: json['transaction'] as String,
      requestId: json['request_id'] as String,
      currency: json['currency'] as String,
      provider: json['provider'] as String,
      amount: (json['amount'] as num).toInt(),
      paymentDt: (json['payment_dt'] as num).toInt(),
      bank: json['bank'] as String,
      deliveryCost: (json['delivery_cost'] as num).toInt(),
      goodsTotal: (json['goods_total'] as num).toInt(),
      customFee: (json['custom_fee'] as num).toInt(),
    );

Map<String, dynamic> _$$PaymentImplToJson(_$PaymentImpl instance) =>
    <String, dynamic>{
      'transaction': instance.transaction,
      'request_id': instance.requestId,
      'currency': instance.currency,
      'provider': instance.provider,
      'amount': instance.amount,
      'payment_dt': instance.paymentDt,
      'bank': instance.bank,
      'delivery_cost': instance.deliveryCost,
      'goods_total': instance.goodsTotal,
      'custom_fee': instance.customFee,
    };

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
  chrtId: (json['chrt_id'] as num).toInt(),
  trackNumber: json['track_number'] as String,
  price: (json['price'] as num).toInt(),
  rid: json['rid'] as String,
  name: json['name'] as String,
  sale: (json['sale'] as num).toInt(),
  size: json['size'] as String,
  totalPrice: (json['total_price'] as num).toInt(),
  nmId: (json['nm_id'] as num).toInt(),
  brand: json['brand'] as String,
  status: (json['status'] as num).toInt(),
);

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'chrt_id': instance.chrtId,
      'track_number': instance.trackNumber,
      'price': instance.price,
      'rid': instance.rid,
      'name': instance.name,
      'sale': instance.sale,
      'size': instance.size,
      'total_price': instance.totalPrice,
      'nm_id': instance.nmId,
      'brand': instance.brand,
      'status': instance.status,
    };
