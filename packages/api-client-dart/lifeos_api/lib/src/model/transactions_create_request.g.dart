// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransactionsCreateRequestTypeEnum
    _$transactionsCreateRequestTypeEnum_income =
    const TransactionsCreateRequestTypeEnum._('income');
const TransactionsCreateRequestTypeEnum
    _$transactionsCreateRequestTypeEnum_expense =
    const TransactionsCreateRequestTypeEnum._('expense');
const TransactionsCreateRequestTypeEnum
    _$transactionsCreateRequestTypeEnum_transfer =
    const TransactionsCreateRequestTypeEnum._('transfer');

TransactionsCreateRequestTypeEnum _$transactionsCreateRequestTypeEnumValueOf(
    String name) {
  switch (name) {
    case 'income':
      return _$transactionsCreateRequestTypeEnum_income;
    case 'expense':
      return _$transactionsCreateRequestTypeEnum_expense;
    case 'transfer':
      return _$transactionsCreateRequestTypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransactionsCreateRequestTypeEnum>
    _$transactionsCreateRequestTypeEnumValues = BuiltSet<
        TransactionsCreateRequestTypeEnum>(const <TransactionsCreateRequestTypeEnum>[
  _$transactionsCreateRequestTypeEnum_income,
  _$transactionsCreateRequestTypeEnum_expense,
  _$transactionsCreateRequestTypeEnum_transfer,
]);

Serializer<TransactionsCreateRequestTypeEnum>
    _$transactionsCreateRequestTypeEnumSerializer =
    _$TransactionsCreateRequestTypeEnumSerializer();

class _$TransactionsCreateRequestTypeEnumSerializer
    implements PrimitiveSerializer<TransactionsCreateRequestTypeEnum> {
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
  final Iterable<Type> types = const <Type>[TransactionsCreateRequestTypeEnum];
  @override
  final String wireName = 'TransactionsCreateRequestTypeEnum';

  @override
  Object serialize(
          Serializers serializers, TransactionsCreateRequestTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  TransactionsCreateRequestTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      TransactionsCreateRequestTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$TransactionsCreateRequest extends TransactionsCreateRequest {
  @override
  final OneOf oneOf;

  factory _$TransactionsCreateRequest(
          [void Function(TransactionsCreateRequestBuilder)? updates]) =>
      (TransactionsCreateRequestBuilder()..update(updates))._build();

  _$TransactionsCreateRequest._({required this.oneOf}) : super._();
  @override
  TransactionsCreateRequest rebuild(
          void Function(TransactionsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsCreateRequestBuilder toBuilder() =>
      TransactionsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsCreateRequest && oneOf == other.oneOf;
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
    return (newBuiltValueToStringHelper(r'TransactionsCreateRequest')
          ..add('oneOf', oneOf))
        .toString();
  }
}

class TransactionsCreateRequestBuilder
    implements
        Builder<TransactionsCreateRequest, TransactionsCreateRequestBuilder> {
  _$TransactionsCreateRequest? _$v;

  OneOf? _oneOf;
  OneOf? get oneOf => _$this._oneOf;
  set oneOf(OneOf? oneOf) => _$this._oneOf = oneOf;

  TransactionsCreateRequestBuilder() {
    TransactionsCreateRequest._defaults(this);
  }

  TransactionsCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _oneOf = $v.oneOf;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsCreateRequest other) {
    _$v = other as _$TransactionsCreateRequest;
  }

  @override
  void update(void Function(TransactionsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsCreateRequest build() => _build();

  _$TransactionsCreateRequest _build() {
    final _$result = _$v ??
        _$TransactionsCreateRequest._(
          oneOf: BuiltValueNullFieldError.checkNotNull(
              oneOf, r'TransactionsCreateRequest', 'oneOf'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
