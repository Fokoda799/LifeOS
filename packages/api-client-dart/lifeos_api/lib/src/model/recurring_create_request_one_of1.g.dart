// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_create_request_one_of1.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurringCreateRequestOneOf1TypeEnum
    _$recurringCreateRequestOneOf1TypeEnum_transfer =
    const RecurringCreateRequestOneOf1TypeEnum._('transfer');

RecurringCreateRequestOneOf1TypeEnum
    _$recurringCreateRequestOneOf1TypeEnumValueOf(String name) {
  switch (name) {
    case 'transfer':
      return _$recurringCreateRequestOneOf1TypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestOneOf1TypeEnum>
    _$recurringCreateRequestOneOf1TypeEnumValues = BuiltSet<
        RecurringCreateRequestOneOf1TypeEnum>(const <RecurringCreateRequestOneOf1TypeEnum>[
  _$recurringCreateRequestOneOf1TypeEnum_transfer,
]);

const RecurringCreateRequestOneOf1FrequencyEnum
    _$recurringCreateRequestOneOf1FrequencyEnum_weekly =
    const RecurringCreateRequestOneOf1FrequencyEnum._('weekly');
const RecurringCreateRequestOneOf1FrequencyEnum
    _$recurringCreateRequestOneOf1FrequencyEnum_monthly =
    const RecurringCreateRequestOneOf1FrequencyEnum._('monthly');
const RecurringCreateRequestOneOf1FrequencyEnum
    _$recurringCreateRequestOneOf1FrequencyEnum_yearly =
    const RecurringCreateRequestOneOf1FrequencyEnum._('yearly');

RecurringCreateRequestOneOf1FrequencyEnum
    _$recurringCreateRequestOneOf1FrequencyEnumValueOf(String name) {
  switch (name) {
    case 'weekly':
      return _$recurringCreateRequestOneOf1FrequencyEnum_weekly;
    case 'monthly':
      return _$recurringCreateRequestOneOf1FrequencyEnum_monthly;
    case 'yearly':
      return _$recurringCreateRequestOneOf1FrequencyEnum_yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestOneOf1FrequencyEnum>
    _$recurringCreateRequestOneOf1FrequencyEnumValues = BuiltSet<
        RecurringCreateRequestOneOf1FrequencyEnum>(const <RecurringCreateRequestOneOf1FrequencyEnum>[
  _$recurringCreateRequestOneOf1FrequencyEnum_weekly,
  _$recurringCreateRequestOneOf1FrequencyEnum_monthly,
  _$recurringCreateRequestOneOf1FrequencyEnum_yearly,
]);

Serializer<RecurringCreateRequestOneOf1TypeEnum>
    _$recurringCreateRequestOneOf1TypeEnumSerializer =
    _$RecurringCreateRequestOneOf1TypeEnumSerializer();
Serializer<RecurringCreateRequestOneOf1FrequencyEnum>
    _$recurringCreateRequestOneOf1FrequencyEnumSerializer =
    _$RecurringCreateRequestOneOf1FrequencyEnumSerializer();

class _$RecurringCreateRequestOneOf1TypeEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestOneOf1TypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'transfer': 'transfer',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'transfer': 'transfer',
  };

  @override
  final Iterable<Type> types = const <Type>[
    RecurringCreateRequestOneOf1TypeEnum
  ];
  @override
  final String wireName = 'RecurringCreateRequestOneOf1TypeEnum';

  @override
  Object serialize(
          Serializers serializers, RecurringCreateRequestOneOf1TypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestOneOf1TypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestOneOf1TypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequestOneOf1FrequencyEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestOneOf1FrequencyEnum> {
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
    RecurringCreateRequestOneOf1FrequencyEnum
  ];
  @override
  final String wireName = 'RecurringCreateRequestOneOf1FrequencyEnum';

  @override
  Object serialize(Serializers serializers,
          RecurringCreateRequestOneOf1FrequencyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestOneOf1FrequencyEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestOneOf1FrequencyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequestOneOf1 extends RecurringCreateRequestOneOf1 {
  @override
  final RecurringCreateRequestOneOf1TypeEnum type;
  @override
  final String amount;
  @override
  final String accountId;
  @override
  final String toAccountId;
  @override
  final RecurringCreateRequestOneOf1FrequencyEnum frequency;
  @override
  final int? interval;
  @override
  final Date startsOn;
  @override
  final Date? endsOn;
  @override
  final String? note;

  factory _$RecurringCreateRequestOneOf1(
          [void Function(RecurringCreateRequestOneOf1Builder)? updates]) =>
      (RecurringCreateRequestOneOf1Builder()..update(updates))._build();

  _$RecurringCreateRequestOneOf1._(
      {required this.type,
      required this.amount,
      required this.accountId,
      required this.toAccountId,
      required this.frequency,
      this.interval,
      required this.startsOn,
      this.endsOn,
      this.note})
      : super._();
  @override
  RecurringCreateRequestOneOf1 rebuild(
          void Function(RecurringCreateRequestOneOf1Builder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringCreateRequestOneOf1Builder toBuilder() =>
      RecurringCreateRequestOneOf1Builder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringCreateRequestOneOf1 &&
        type == other.type &&
        amount == other.amount &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        frequency == other.frequency &&
        interval == other.interval &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, frequency.hashCode);
    _$hash = $jc(_$hash, interval.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurringCreateRequestOneOf1')
          ..add('type', type)
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('frequency', frequency)
          ..add('interval', interval)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('note', note))
        .toString();
  }
}

class RecurringCreateRequestOneOf1Builder
    implements
        Builder<RecurringCreateRequestOneOf1,
            RecurringCreateRequestOneOf1Builder> {
  _$RecurringCreateRequestOneOf1? _$v;

  RecurringCreateRequestOneOf1TypeEnum? _type;
  RecurringCreateRequestOneOf1TypeEnum? get type => _$this._type;
  set type(RecurringCreateRequestOneOf1TypeEnum? type) => _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _toAccountId;
  String? get toAccountId => _$this._toAccountId;
  set toAccountId(String? toAccountId) => _$this._toAccountId = toAccountId;

  RecurringCreateRequestOneOf1FrequencyEnum? _frequency;
  RecurringCreateRequestOneOf1FrequencyEnum? get frequency => _$this._frequency;
  set frequency(RecurringCreateRequestOneOf1FrequencyEnum? frequency) =>
      _$this._frequency = frequency;

  int? _interval;
  int? get interval => _$this._interval;
  set interval(int? interval) => _$this._interval = interval;

  Date? _startsOn;
  Date? get startsOn => _$this._startsOn;
  set startsOn(Date? startsOn) => _$this._startsOn = startsOn;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(Date? endsOn) => _$this._endsOn = endsOn;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  RecurringCreateRequestOneOf1Builder() {
    RecurringCreateRequestOneOf1._defaults(this);
  }

  RecurringCreateRequestOneOf1Builder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _amount = $v.amount;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _frequency = $v.frequency;
      _interval = $v.interval;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringCreateRequestOneOf1 other) {
    _$v = other as _$RecurringCreateRequestOneOf1;
  }

  @override
  void update(void Function(RecurringCreateRequestOneOf1Builder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringCreateRequestOneOf1 build() => _build();

  _$RecurringCreateRequestOneOf1 _build() {
    final _$result = _$v ??
        _$RecurringCreateRequestOneOf1._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RecurringCreateRequestOneOf1', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'RecurringCreateRequestOneOf1', 'amount'),
          accountId: BuiltValueNullFieldError.checkNotNull(
              accountId, r'RecurringCreateRequestOneOf1', 'accountId'),
          toAccountId: BuiltValueNullFieldError.checkNotNull(
              toAccountId, r'RecurringCreateRequestOneOf1', 'toAccountId'),
          frequency: BuiltValueNullFieldError.checkNotNull(
              frequency, r'RecurringCreateRequestOneOf1', 'frequency'),
          interval: interval,
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'RecurringCreateRequestOneOf1', 'startsOn'),
          endsOn: endsOn,
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
