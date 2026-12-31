// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurringCreateRequestTypeEnum _$recurringCreateRequestTypeEnum_income =
    const RecurringCreateRequestTypeEnum._('income');
const RecurringCreateRequestTypeEnum _$recurringCreateRequestTypeEnum_expense =
    const RecurringCreateRequestTypeEnum._('expense');
const RecurringCreateRequestTypeEnum _$recurringCreateRequestTypeEnum_transfer =
    const RecurringCreateRequestTypeEnum._('transfer');

RecurringCreateRequestTypeEnum _$recurringCreateRequestTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'income':
      return _$recurringCreateRequestTypeEnum_income;
    case 'expense':
      return _$recurringCreateRequestTypeEnum_expense;
    case 'transfer':
      return _$recurringCreateRequestTypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestTypeEnum>
    _$recurringCreateRequestTypeEnumValues = BuiltSet<
        RecurringCreateRequestTypeEnum>(const <RecurringCreateRequestTypeEnum>[
  _$recurringCreateRequestTypeEnum_income,
  _$recurringCreateRequestTypeEnum_expense,
  _$recurringCreateRequestTypeEnum_transfer,
]);

const RecurringCreateRequestFrequencyEnum
    _$recurringCreateRequestFrequencyEnum_weekly =
    const RecurringCreateRequestFrequencyEnum._('weekly');
const RecurringCreateRequestFrequencyEnum
    _$recurringCreateRequestFrequencyEnum_monthly =
    const RecurringCreateRequestFrequencyEnum._('monthly');
const RecurringCreateRequestFrequencyEnum
    _$recurringCreateRequestFrequencyEnum_yearly =
    const RecurringCreateRequestFrequencyEnum._('yearly');

RecurringCreateRequestFrequencyEnum
    _$recurringCreateRequestFrequencyEnumValueOf(String name) {
  switch (name) {
    case 'weekly':
      return _$recurringCreateRequestFrequencyEnum_weekly;
    case 'monthly':
      return _$recurringCreateRequestFrequencyEnum_monthly;
    case 'yearly':
      return _$recurringCreateRequestFrequencyEnum_yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestFrequencyEnum>
    _$recurringCreateRequestFrequencyEnumValues = BuiltSet<
        RecurringCreateRequestFrequencyEnum>(const <RecurringCreateRequestFrequencyEnum>[
  _$recurringCreateRequestFrequencyEnum_weekly,
  _$recurringCreateRequestFrequencyEnum_monthly,
  _$recurringCreateRequestFrequencyEnum_yearly,
]);

Serializer<RecurringCreateRequestTypeEnum>
    _$recurringCreateRequestTypeEnumSerializer =
    _$RecurringCreateRequestTypeEnumSerializer();
Serializer<RecurringCreateRequestFrequencyEnum>
    _$recurringCreateRequestFrequencyEnumSerializer =
    _$RecurringCreateRequestFrequencyEnumSerializer();

class _$RecurringCreateRequestTypeEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'income': 'income',
    'expense': 'expense',
    'transfer': 'transfer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'income': 'income',
    'expense': 'expense',
    'transfer': 'transfer',
  };

  @override
  final Iterable<Type> types = const <Type>[RecurringCreateRequestTypeEnum];
  @override
  final String wireName = 'RecurringCreateRequestTypeEnum';

  @override
  Object serialize(
          Serializers serializers, RecurringCreateRequestTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequestFrequencyEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestFrequencyEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'weekly': 'weekly',
    'monthly': 'monthly',
    'yearly': 'yearly',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'weekly': 'weekly',
    'monthly': 'monthly',
    'yearly': 'yearly',
  };

  @override
  final Iterable<Type> types = const <Type>[
    RecurringCreateRequestFrequencyEnum
  ];
  @override
  final String wireName = 'RecurringCreateRequestFrequencyEnum';

  @override
  Object serialize(
          Serializers serializers, RecurringCreateRequestFrequencyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestFrequencyEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestFrequencyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequest extends RecurringCreateRequest {
  @override
  final OneOf oneOf;

  factory _$RecurringCreateRequest(
          [void Function(RecurringCreateRequestBuilder)? updates]) =>
      (RecurringCreateRequestBuilder()..update(updates))._build();

  _$RecurringCreateRequest._({required this.oneOf}) : super._();
  @override
  RecurringCreateRequest rebuild(
          void Function(RecurringCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringCreateRequestBuilder toBuilder() =>
      RecurringCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringCreateRequest && oneOf == other.oneOf;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, oneOf.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurringCreateRequest')
          ..add('oneOf', oneOf))
        .toString();
  }
}

class RecurringCreateRequestBuilder
    implements Builder<RecurringCreateRequest, RecurringCreateRequestBuilder> {
  _$RecurringCreateRequest? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  RecurringCreateRequestBuilder() {
    RecurringCreateRequest._defaults(this);
  }

  RecurringCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringCreateRequest other) {
    _$v = other as _$RecurringCreateRequest;
  }

  @override
  void update(void Function(RecurringCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringCreateRequest build() => _build();

  _$RecurringCreateRequest _build() {
    final _$result = _$v ??
        _$RecurringCreateRequest._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
              oneOf, r'RecurringCreateRequest', 'oneOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
