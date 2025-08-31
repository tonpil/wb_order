// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Order _$OrderFromJson(Map<String, dynamic> json) {
  return _Order.fromJson(json);
}

/// @nodoc
mixin _$Order {
  String get orderUid => throw _privateConstructorUsedError;
  String get trackNumber => throw _privateConstructorUsedError;
  String? get entry => throw _privateConstructorUsedError;
  Delivery get delivery => throw _privateConstructorUsedError;
  Payment get payment => throw _privateConstructorUsedError;
  List<Item> get items => throw _privateConstructorUsedError;
  String? get locale => throw _privateConstructorUsedError;
  String? get internalSignature => throw _privateConstructorUsedError;
  String? get customerId => throw _privateConstructorUsedError;
  String? get deliveryService => throw _privateConstructorUsedError;
  String? get shardKey => throw _privateConstructorUsedError;
  int? get smId => throw _privateConstructorUsedError;
  DateTime get dateCreated => throw _privateConstructorUsedError;
  String? get oofShard => throw _privateConstructorUsedError;

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderCopyWith<Order> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderCopyWith<$Res> {
  factory $OrderCopyWith(Order value, $Res Function(Order) then) =
      _$OrderCopyWithImpl<$Res, Order>;
  @useResult
  $Res call({
    String orderUid,
    String trackNumber,
    String? entry,
    Delivery delivery,
    Payment payment,
    List<Item> items,
    String? locale,
    String? internalSignature,
    String? customerId,
    String? deliveryService,
    String? shardKey,
    int? smId,
    DateTime dateCreated,
    String? oofShard,
  });

  $DeliveryCopyWith<$Res> get delivery;
  $PaymentCopyWith<$Res> get payment;
}

/// @nodoc
class _$OrderCopyWithImpl<$Res, $Val extends Order>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderUid = null,
    Object? trackNumber = null,
    Object? entry = freezed,
    Object? delivery = null,
    Object? payment = null,
    Object? items = null,
    Object? locale = freezed,
    Object? internalSignature = freezed,
    Object? customerId = freezed,
    Object? deliveryService = freezed,
    Object? shardKey = freezed,
    Object? smId = freezed,
    Object? dateCreated = null,
    Object? oofShard = freezed,
  }) {
    return _then(
      _value.copyWith(
            orderUid:
                null == orderUid
                    ? _value.orderUid
                    : orderUid // ignore: cast_nullable_to_non_nullable
                        as String,
            trackNumber:
                null == trackNumber
                    ? _value.trackNumber
                    : trackNumber // ignore: cast_nullable_to_non_nullable
                        as String,
            entry:
                freezed == entry
                    ? _value.entry
                    : entry // ignore: cast_nullable_to_non_nullable
                        as String?,
            delivery:
                null == delivery
                    ? _value.delivery
                    : delivery // ignore: cast_nullable_to_non_nullable
                        as Delivery,
            payment:
                null == payment
                    ? _value.payment
                    : payment // ignore: cast_nullable_to_non_nullable
                        as Payment,
            items:
                null == items
                    ? _value.items
                    : items // ignore: cast_nullable_to_non_nullable
                        as List<Item>,
            locale:
                freezed == locale
                    ? _value.locale
                    : locale // ignore: cast_nullable_to_non_nullable
                        as String?,
            internalSignature:
                freezed == internalSignature
                    ? _value.internalSignature
                    : internalSignature // ignore: cast_nullable_to_non_nullable
                        as String?,
            customerId:
                freezed == customerId
                    ? _value.customerId
                    : customerId // ignore: cast_nullable_to_non_nullable
                        as String?,
            deliveryService:
                freezed == deliveryService
                    ? _value.deliveryService
                    : deliveryService // ignore: cast_nullable_to_non_nullable
                        as String?,
            shardKey:
                freezed == shardKey
                    ? _value.shardKey
                    : shardKey // ignore: cast_nullable_to_non_nullable
                        as String?,
            smId:
                freezed == smId
                    ? _value.smId
                    : smId // ignore: cast_nullable_to_non_nullable
                        as int?,
            dateCreated:
                null == dateCreated
                    ? _value.dateCreated
                    : dateCreated // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            oofShard:
                freezed == oofShard
                    ? _value.oofShard
                    : oofShard // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DeliveryCopyWith<$Res> get delivery {
    return $DeliveryCopyWith<$Res>(_value.delivery, (value) {
      return _then(_value.copyWith(delivery: value) as $Val);
    });
  }

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentCopyWith<$Res> get payment {
    return $PaymentCopyWith<$Res>(_value.payment, (value) {
      return _then(_value.copyWith(payment: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderImplCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$$OrderImplCopyWith(
    _$OrderImpl value,
    $Res Function(_$OrderImpl) then,
  ) = __$$OrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String orderUid,
    String trackNumber,
    String? entry,
    Delivery delivery,
    Payment payment,
    List<Item> items,
    String? locale,
    String? internalSignature,
    String? customerId,
    String? deliveryService,
    String? shardKey,
    int? smId,
    DateTime dateCreated,
    String? oofShard,
  });

  @override
  $DeliveryCopyWith<$Res> get delivery;
  @override
  $PaymentCopyWith<$Res> get payment;
}

/// @nodoc
class __$$OrderImplCopyWithImpl<$Res>
    extends _$OrderCopyWithImpl<$Res, _$OrderImpl>
    implements _$$OrderImplCopyWith<$Res> {
  __$$OrderImplCopyWithImpl(
    _$OrderImpl _value,
    $Res Function(_$OrderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderUid = null,
    Object? trackNumber = null,
    Object? entry = freezed,
    Object? delivery = null,
    Object? payment = null,
    Object? items = null,
    Object? locale = freezed,
    Object? internalSignature = freezed,
    Object? customerId = freezed,
    Object? deliveryService = freezed,
    Object? shardKey = freezed,
    Object? smId = freezed,
    Object? dateCreated = null,
    Object? oofShard = freezed,
  }) {
    return _then(
      _$OrderImpl(
        orderUid:
            null == orderUid
                ? _value.orderUid
                : orderUid // ignore: cast_nullable_to_non_nullable
                    as String,
        trackNumber:
            null == trackNumber
                ? _value.trackNumber
                : trackNumber // ignore: cast_nullable_to_non_nullable
                    as String,
        entry:
            freezed == entry
                ? _value.entry
                : entry // ignore: cast_nullable_to_non_nullable
                    as String?,
        delivery:
            null == delivery
                ? _value.delivery
                : delivery // ignore: cast_nullable_to_non_nullable
                    as Delivery,
        payment:
            null == payment
                ? _value.payment
                : payment // ignore: cast_nullable_to_non_nullable
                    as Payment,
        items:
            null == items
                ? _value._items
                : items // ignore: cast_nullable_to_non_nullable
                    as List<Item>,
        locale:
            freezed == locale
                ? _value.locale
                : locale // ignore: cast_nullable_to_non_nullable
                    as String?,
        internalSignature:
            freezed == internalSignature
                ? _value.internalSignature
                : internalSignature // ignore: cast_nullable_to_non_nullable
                    as String?,
        customerId:
            freezed == customerId
                ? _value.customerId
                : customerId // ignore: cast_nullable_to_non_nullable
                    as String?,
        deliveryService:
            freezed == deliveryService
                ? _value.deliveryService
                : deliveryService // ignore: cast_nullable_to_non_nullable
                    as String?,
        shardKey:
            freezed == shardKey
                ? _value.shardKey
                : shardKey // ignore: cast_nullable_to_non_nullable
                    as String?,
        smId:
            freezed == smId
                ? _value.smId
                : smId // ignore: cast_nullable_to_non_nullable
                    as int?,
        dateCreated:
            null == dateCreated
                ? _value.dateCreated
                : dateCreated // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        oofShard:
            freezed == oofShard
                ? _value.oofShard
                : oofShard // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderImpl implements _Order {
  const _$OrderImpl({
    required this.orderUid,
    required this.trackNumber,
    this.entry,
    required this.delivery,
    required this.payment,
    required final List<Item> items,
    this.locale,
    this.internalSignature,
    this.customerId,
    this.deliveryService,
    this.shardKey,
    this.smId,
    required this.dateCreated,
    this.oofShard,
  }) : _items = items;

  factory _$OrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderImplFromJson(json);

  @override
  final String orderUid;
  @override
  final String trackNumber;
  @override
  final String? entry;
  @override
  final Delivery delivery;
  @override
  final Payment payment;
  final List<Item> _items;
  @override
  List<Item> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? locale;
  @override
  final String? internalSignature;
  @override
  final String? customerId;
  @override
  final String? deliveryService;
  @override
  final String? shardKey;
  @override
  final int? smId;
  @override
  final DateTime dateCreated;
  @override
  final String? oofShard;

  @override
  String toString() {
    return 'Order(orderUid: $orderUid, trackNumber: $trackNumber, entry: $entry, delivery: $delivery, payment: $payment, items: $items, locale: $locale, internalSignature: $internalSignature, customerId: $customerId, deliveryService: $deliveryService, shardKey: $shardKey, smId: $smId, dateCreated: $dateCreated, oofShard: $oofShard)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderImpl &&
            (identical(other.orderUid, orderUid) ||
                other.orderUid == orderUid) &&
            (identical(other.trackNumber, trackNumber) ||
                other.trackNumber == trackNumber) &&
            (identical(other.entry, entry) || other.entry == entry) &&
            (identical(other.delivery, delivery) ||
                other.delivery == delivery) &&
            (identical(other.payment, payment) || other.payment == payment) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.locale, locale) || other.locale == locale) &&
            (identical(other.internalSignature, internalSignature) ||
                other.internalSignature == internalSignature) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.deliveryService, deliveryService) ||
                other.deliveryService == deliveryService) &&
            (identical(other.shardKey, shardKey) ||
                other.shardKey == shardKey) &&
            (identical(other.smId, smId) || other.smId == smId) &&
            (identical(other.dateCreated, dateCreated) ||
                other.dateCreated == dateCreated) &&
            (identical(other.oofShard, oofShard) ||
                other.oofShard == oofShard));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    orderUid,
    trackNumber,
    entry,
    delivery,
    payment,
    const DeepCollectionEquality().hash(_items),
    locale,
    internalSignature,
    customerId,
    deliveryService,
    shardKey,
    smId,
    dateCreated,
    oofShard,
  );

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      __$$OrderImplCopyWithImpl<_$OrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderImplToJson(this);
  }
}

abstract class _Order implements Order {
  const factory _Order({
    required final String orderUid,
    required final String trackNumber,
    final String? entry,
    required final Delivery delivery,
    required final Payment payment,
    required final List<Item> items,
    final String? locale,
    final String? internalSignature,
    final String? customerId,
    final String? deliveryService,
    final String? shardKey,
    final int? smId,
    required final DateTime dateCreated,
    final String? oofShard,
  }) = _$OrderImpl;

  factory _Order.fromJson(Map<String, dynamic> json) = _$OrderImpl.fromJson;

  @override
  String get orderUid;
  @override
  String get trackNumber;
  @override
  String? get entry;
  @override
  Delivery get delivery;
  @override
  Payment get payment;
  @override
  List<Item> get items;
  @override
  String? get locale;
  @override
  String? get internalSignature;
  @override
  String? get customerId;
  @override
  String? get deliveryService;
  @override
  String? get shardKey;
  @override
  int? get smId;
  @override
  DateTime get dateCreated;
  @override
  String? get oofShard;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Delivery _$DeliveryFromJson(Map<String, dynamic> json) {
  return _Delivery.fromJson(json);
}

/// @nodoc
mixin _$Delivery {
  String get name => throw _privateConstructorUsedError;
  String get phone => throw _privateConstructorUsedError;
  String get zip => throw _privateConstructorUsedError;
  String get city => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;

  /// Serializes this Delivery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryCopyWith<Delivery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryCopyWith<$Res> {
  factory $DeliveryCopyWith(Delivery value, $Res Function(Delivery) then) =
      _$DeliveryCopyWithImpl<$Res, Delivery>;
  @useResult
  $Res call({
    String name,
    String phone,
    String zip,
    String city,
    String address,
    String region,
    String email,
  });
}

/// @nodoc
class _$DeliveryCopyWithImpl<$Res, $Val extends Delivery>
    implements $DeliveryCopyWith<$Res> {
  _$DeliveryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? phone = null,
    Object? zip = null,
    Object? city = null,
    Object? address = null,
    Object? region = null,
    Object? email = null,
  }) {
    return _then(
      _value.copyWith(
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            phone:
                null == phone
                    ? _value.phone
                    : phone // ignore: cast_nullable_to_non_nullable
                        as String,
            zip:
                null == zip
                    ? _value.zip
                    : zip // ignore: cast_nullable_to_non_nullable
                        as String,
            city:
                null == city
                    ? _value.city
                    : city // ignore: cast_nullable_to_non_nullable
                        as String,
            address:
                null == address
                    ? _value.address
                    : address // ignore: cast_nullable_to_non_nullable
                        as String,
            region:
                null == region
                    ? _value.region
                    : region // ignore: cast_nullable_to_non_nullable
                        as String,
            email:
                null == email
                    ? _value.email
                    : email // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeliveryImplCopyWith<$Res>
    implements $DeliveryCopyWith<$Res> {
  factory _$$DeliveryImplCopyWith(
    _$DeliveryImpl value,
    $Res Function(_$DeliveryImpl) then,
  ) = __$$DeliveryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String phone,
    String zip,
    String city,
    String address,
    String region,
    String email,
  });
}

/// @nodoc
class __$$DeliveryImplCopyWithImpl<$Res>
    extends _$DeliveryCopyWithImpl<$Res, _$DeliveryImpl>
    implements _$$DeliveryImplCopyWith<$Res> {
  __$$DeliveryImplCopyWithImpl(
    _$DeliveryImpl _value,
    $Res Function(_$DeliveryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? phone = null,
    Object? zip = null,
    Object? city = null,
    Object? address = null,
    Object? region = null,
    Object? email = null,
  }) {
    return _then(
      _$DeliveryImpl(
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        phone:
            null == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                    as String,
        zip:
            null == zip
                ? _value.zip
                : zip // ignore: cast_nullable_to_non_nullable
                    as String,
        city:
            null == city
                ? _value.city
                : city // ignore: cast_nullable_to_non_nullable
                    as String,
        address:
            null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                    as String,
        region:
            null == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                    as String,
        email:
            null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryImpl implements _Delivery {
  const _$DeliveryImpl({
    required this.name,
    required this.phone,
    required this.zip,
    required this.city,
    required this.address,
    required this.region,
    required this.email,
  });

  factory _$DeliveryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryImplFromJson(json);

  @override
  final String name;
  @override
  final String phone;
  @override
  final String zip;
  @override
  final String city;
  @override
  final String address;
  @override
  final String region;
  @override
  final String email;

  @override
  String toString() {
    return 'Delivery(name: $name, phone: $phone, zip: $zip, city: $city, address: $address, region: $region, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.zip, zip) || other.zip == zip) &&
            (identical(other.city, city) || other.city == city) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, phone, zip, city, address, region, email);

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      __$$DeliveryImplCopyWithImpl<_$DeliveryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryImplToJson(this);
  }
}

abstract class _Delivery implements Delivery {
  const factory _Delivery({
    required final String name,
    required final String phone,
    required final String zip,
    required final String city,
    required final String address,
    required final String region,
    required final String email,
  }) = _$DeliveryImpl;

  factory _Delivery.fromJson(Map<String, dynamic> json) =
      _$DeliveryImpl.fromJson;

  @override
  String get name;
  @override
  String get phone;
  @override
  String get zip;
  @override
  String get city;
  @override
  String get address;
  @override
  String get region;
  @override
  String get email;

  /// Create a copy of Delivery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryImplCopyWith<_$DeliveryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Payment _$PaymentFromJson(Map<String, dynamic> json) {
  return _Payment.fromJson(json);
}

/// @nodoc
mixin _$Payment {
  String get transaction => throw _privateConstructorUsedError;
  String get requestId => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get provider => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  int get paymentDt => throw _privateConstructorUsedError;
  String get bank => throw _privateConstructorUsedError;
  int get deliveryCost => throw _privateConstructorUsedError;
  int get goodsTotal => throw _privateConstructorUsedError;
  int get customFee => throw _privateConstructorUsedError;

  /// Serializes this Payment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentCopyWith<Payment> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentCopyWith<$Res> {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) then) =
      _$PaymentCopyWithImpl<$Res, Payment>;
  @useResult
  $Res call({
    String transaction,
    String requestId,
    String currency,
    String provider,
    int amount,
    int paymentDt,
    String bank,
    int deliveryCost,
    int goodsTotal,
    int customFee,
  });
}

/// @nodoc
class _$PaymentCopyWithImpl<$Res, $Val extends Payment>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transaction = null,
    Object? requestId = null,
    Object? currency = null,
    Object? provider = null,
    Object? amount = null,
    Object? paymentDt = null,
    Object? bank = null,
    Object? deliveryCost = null,
    Object? goodsTotal = null,
    Object? customFee = null,
  }) {
    return _then(
      _value.copyWith(
            transaction:
                null == transaction
                    ? _value.transaction
                    : transaction // ignore: cast_nullable_to_non_nullable
                        as String,
            requestId:
                null == requestId
                    ? _value.requestId
                    : requestId // ignore: cast_nullable_to_non_nullable
                        as String,
            currency:
                null == currency
                    ? _value.currency
                    : currency // ignore: cast_nullable_to_non_nullable
                        as String,
            provider:
                null == provider
                    ? _value.provider
                    : provider // ignore: cast_nullable_to_non_nullable
                        as String,
            amount:
                null == amount
                    ? _value.amount
                    : amount // ignore: cast_nullable_to_non_nullable
                        as int,
            paymentDt:
                null == paymentDt
                    ? _value.paymentDt
                    : paymentDt // ignore: cast_nullable_to_non_nullable
                        as int,
            bank:
                null == bank
                    ? _value.bank
                    : bank // ignore: cast_nullable_to_non_nullable
                        as String,
            deliveryCost:
                null == deliveryCost
                    ? _value.deliveryCost
                    : deliveryCost // ignore: cast_nullable_to_non_nullable
                        as int,
            goodsTotal:
                null == goodsTotal
                    ? _value.goodsTotal
                    : goodsTotal // ignore: cast_nullable_to_non_nullable
                        as int,
            customFee:
                null == customFee
                    ? _value.customFee
                    : customFee // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentImplCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$$PaymentImplCopyWith(
    _$PaymentImpl value,
    $Res Function(_$PaymentImpl) then,
  ) = __$$PaymentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String transaction,
    String requestId,
    String currency,
    String provider,
    int amount,
    int paymentDt,
    String bank,
    int deliveryCost,
    int goodsTotal,
    int customFee,
  });
}

/// @nodoc
class __$$PaymentImplCopyWithImpl<$Res>
    extends _$PaymentCopyWithImpl<$Res, _$PaymentImpl>
    implements _$$PaymentImplCopyWith<$Res> {
  __$$PaymentImplCopyWithImpl(
    _$PaymentImpl _value,
    $Res Function(_$PaymentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? transaction = null,
    Object? requestId = null,
    Object? currency = null,
    Object? provider = null,
    Object? amount = null,
    Object? paymentDt = null,
    Object? bank = null,
    Object? deliveryCost = null,
    Object? goodsTotal = null,
    Object? customFee = null,
  }) {
    return _then(
      _$PaymentImpl(
        transaction:
            null == transaction
                ? _value.transaction
                : transaction // ignore: cast_nullable_to_non_nullable
                    as String,
        requestId:
            null == requestId
                ? _value.requestId
                : requestId // ignore: cast_nullable_to_non_nullable
                    as String,
        currency:
            null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                    as String,
        provider:
            null == provider
                ? _value.provider
                : provider // ignore: cast_nullable_to_non_nullable
                    as String,
        amount:
            null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                    as int,
        paymentDt:
            null == paymentDt
                ? _value.paymentDt
                : paymentDt // ignore: cast_nullable_to_non_nullable
                    as int,
        bank:
            null == bank
                ? _value.bank
                : bank // ignore: cast_nullable_to_non_nullable
                    as String,
        deliveryCost:
            null == deliveryCost
                ? _value.deliveryCost
                : deliveryCost // ignore: cast_nullable_to_non_nullable
                    as int,
        goodsTotal:
            null == goodsTotal
                ? _value.goodsTotal
                : goodsTotal // ignore: cast_nullable_to_non_nullable
                    as int,
        customFee:
            null == customFee
                ? _value.customFee
                : customFee // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentImpl implements _Payment {
  const _$PaymentImpl({
    required this.transaction,
    required this.requestId,
    required this.currency,
    required this.provider,
    required this.amount,
    required this.paymentDt,
    required this.bank,
    required this.deliveryCost,
    required this.goodsTotal,
    required this.customFee,
  });

  factory _$PaymentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentImplFromJson(json);

  @override
  final String transaction;
  @override
  final String requestId;
  @override
  final String currency;
  @override
  final String provider;
  @override
  final int amount;
  @override
  final int paymentDt;
  @override
  final String bank;
  @override
  final int deliveryCost;
  @override
  final int goodsTotal;
  @override
  final int customFee;

  @override
  String toString() {
    return 'Payment(transaction: $transaction, requestId: $requestId, currency: $currency, provider: $provider, amount: $amount, paymentDt: $paymentDt, bank: $bank, deliveryCost: $deliveryCost, goodsTotal: $goodsTotal, customFee: $customFee)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentImpl &&
            (identical(other.transaction, transaction) ||
                other.transaction == transaction) &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.provider, provider) ||
                other.provider == provider) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paymentDt, paymentDt) ||
                other.paymentDt == paymentDt) &&
            (identical(other.bank, bank) || other.bank == bank) &&
            (identical(other.deliveryCost, deliveryCost) ||
                other.deliveryCost == deliveryCost) &&
            (identical(other.goodsTotal, goodsTotal) ||
                other.goodsTotal == goodsTotal) &&
            (identical(other.customFee, customFee) ||
                other.customFee == customFee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    transaction,
    requestId,
    currency,
    provider,
    amount,
    paymentDt,
    bank,
    deliveryCost,
    goodsTotal,
    customFee,
  );

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      __$$PaymentImplCopyWithImpl<_$PaymentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentImplToJson(this);
  }
}

abstract class _Payment implements Payment {
  const factory _Payment({
    required final String transaction,
    required final String requestId,
    required final String currency,
    required final String provider,
    required final int amount,
    required final int paymentDt,
    required final String bank,
    required final int deliveryCost,
    required final int goodsTotal,
    required final int customFee,
  }) = _$PaymentImpl;

  factory _Payment.fromJson(Map<String, dynamic> json) = _$PaymentImpl.fromJson;

  @override
  String get transaction;
  @override
  String get requestId;
  @override
  String get currency;
  @override
  String get provider;
  @override
  int get amount;
  @override
  int get paymentDt;
  @override
  String get bank;
  @override
  int get deliveryCost;
  @override
  int get goodsTotal;
  @override
  int get customFee;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Item _$ItemFromJson(Map<String, dynamic> json) {
  return _Item.fromJson(json);
}

/// @nodoc
mixin _$Item {
  int get chrtId => throw _privateConstructorUsedError;
  String get trackNumber => throw _privateConstructorUsedError;
  int get price => throw _privateConstructorUsedError;
  String get rid => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get sale => throw _privateConstructorUsedError;
  String get size => throw _privateConstructorUsedError;
  int get totalPrice => throw _privateConstructorUsedError;
  int get nmId => throw _privateConstructorUsedError;
  String get brand => throw _privateConstructorUsedError;
  int get status => throw _privateConstructorUsedError;

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemCopyWith<Item> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCopyWith<$Res> {
  factory $ItemCopyWith(Item value, $Res Function(Item) then) =
      _$ItemCopyWithImpl<$Res, Item>;
  @useResult
  $Res call({
    int chrtId,
    String trackNumber,
    int price,
    String rid,
    String name,
    int sale,
    String size,
    int totalPrice,
    int nmId,
    String brand,
    int status,
  });
}

/// @nodoc
class _$ItemCopyWithImpl<$Res, $Val extends Item>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chrtId = null,
    Object? trackNumber = null,
    Object? price = null,
    Object? rid = null,
    Object? name = null,
    Object? sale = null,
    Object? size = null,
    Object? totalPrice = null,
    Object? nmId = null,
    Object? brand = null,
    Object? status = null,
  }) {
    return _then(
      _value.copyWith(
            chrtId:
                null == chrtId
                    ? _value.chrtId
                    : chrtId // ignore: cast_nullable_to_non_nullable
                        as int,
            trackNumber:
                null == trackNumber
                    ? _value.trackNumber
                    : trackNumber // ignore: cast_nullable_to_non_nullable
                        as String,
            price:
                null == price
                    ? _value.price
                    : price // ignore: cast_nullable_to_non_nullable
                        as int,
            rid:
                null == rid
                    ? _value.rid
                    : rid // ignore: cast_nullable_to_non_nullable
                        as String,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            sale:
                null == sale
                    ? _value.sale
                    : sale // ignore: cast_nullable_to_non_nullable
                        as int,
            size:
                null == size
                    ? _value.size
                    : size // ignore: cast_nullable_to_non_nullable
                        as String,
            totalPrice:
                null == totalPrice
                    ? _value.totalPrice
                    : totalPrice // ignore: cast_nullable_to_non_nullable
                        as int,
            nmId:
                null == nmId
                    ? _value.nmId
                    : nmId // ignore: cast_nullable_to_non_nullable
                        as int,
            brand:
                null == brand
                    ? _value.brand
                    : brand // ignore: cast_nullable_to_non_nullable
                        as String,
            status:
                null == status
                    ? _value.status
                    : status // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemImplCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$$ItemImplCopyWith(
    _$ItemImpl value,
    $Res Function(_$ItemImpl) then,
  ) = __$$ItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int chrtId,
    String trackNumber,
    int price,
    String rid,
    String name,
    int sale,
    String size,
    int totalPrice,
    int nmId,
    String brand,
    int status,
  });
}

/// @nodoc
class __$$ItemImplCopyWithImpl<$Res>
    extends _$ItemCopyWithImpl<$Res, _$ItemImpl>
    implements _$$ItemImplCopyWith<$Res> {
  __$$ItemImplCopyWithImpl(_$ItemImpl _value, $Res Function(_$ItemImpl) _then)
    : super(_value, _then);

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chrtId = null,
    Object? trackNumber = null,
    Object? price = null,
    Object? rid = null,
    Object? name = null,
    Object? sale = null,
    Object? size = null,
    Object? totalPrice = null,
    Object? nmId = null,
    Object? brand = null,
    Object? status = null,
  }) {
    return _then(
      _$ItemImpl(
        chrtId:
            null == chrtId
                ? _value.chrtId
                : chrtId // ignore: cast_nullable_to_non_nullable
                    as int,
        trackNumber:
            null == trackNumber
                ? _value.trackNumber
                : trackNumber // ignore: cast_nullable_to_non_nullable
                    as String,
        price:
            null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                    as int,
        rid:
            null == rid
                ? _value.rid
                : rid // ignore: cast_nullable_to_non_nullable
                    as String,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        sale:
            null == sale
                ? _value.sale
                : sale // ignore: cast_nullable_to_non_nullable
                    as int,
        size:
            null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                    as String,
        totalPrice:
            null == totalPrice
                ? _value.totalPrice
                : totalPrice // ignore: cast_nullable_to_non_nullable
                    as int,
        nmId:
            null == nmId
                ? _value.nmId
                : nmId // ignore: cast_nullable_to_non_nullable
                    as int,
        brand:
            null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                    as String,
        status:
            null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemImpl implements _Item {
  const _$ItemImpl({
    required this.chrtId,
    required this.trackNumber,
    required this.price,
    required this.rid,
    required this.name,
    required this.sale,
    required this.size,
    required this.totalPrice,
    required this.nmId,
    required this.brand,
    required this.status,
  });

  factory _$ItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemImplFromJson(json);

  @override
  final int chrtId;
  @override
  final String trackNumber;
  @override
  final int price;
  @override
  final String rid;
  @override
  final String name;
  @override
  final int sale;
  @override
  final String size;
  @override
  final int totalPrice;
  @override
  final int nmId;
  @override
  final String brand;
  @override
  final int status;

  @override
  String toString() {
    return 'Item(chrtId: $chrtId, trackNumber: $trackNumber, price: $price, rid: $rid, name: $name, sale: $sale, size: $size, totalPrice: $totalPrice, nmId: $nmId, brand: $brand, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemImpl &&
            (identical(other.chrtId, chrtId) || other.chrtId == chrtId) &&
            (identical(other.trackNumber, trackNumber) ||
                other.trackNumber == trackNumber) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.rid, rid) || other.rid == rid) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sale, sale) || other.sale == sale) &&
            (identical(other.size, size) || other.size == size) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice) &&
            (identical(other.nmId, nmId) || other.nmId == nmId) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    chrtId,
    trackNumber,
    price,
    rid,
    name,
    sale,
    size,
    totalPrice,
    nmId,
    brand,
    status,
  );

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      __$$ItemImplCopyWithImpl<_$ItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemImplToJson(this);
  }
}

abstract class _Item implements Item {
  const factory _Item({
    required final int chrtId,
    required final String trackNumber,
    required final int price,
    required final String rid,
    required final String name,
    required final int sale,
    required final String size,
    required final int totalPrice,
    required final int nmId,
    required final String brand,
    required final int status,
  }) = _$ItemImpl;

  factory _Item.fromJson(Map<String, dynamic> json) = _$ItemImpl.fromJson;

  @override
  int get chrtId;
  @override
  String get trackNumber;
  @override
  int get price;
  @override
  String get rid;
  @override
  String get name;
  @override
  int get sale;
  @override
  String get size;
  @override
  int get totalPrice;
  @override
  int get nmId;
  @override
  String get brand;
  @override
  int get status;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
