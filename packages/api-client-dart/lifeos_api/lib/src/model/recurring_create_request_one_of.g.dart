// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_create_request_one_of.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurringCreateRequestOneOfTypeEnum
    _$recurringCreateRequestOneOfTypeEnum_income =
    const RecurringCreateRequestOneOfTypeEnum._('income');
const RecurringCreateRequestOneOfTypeEnum
    _$recurringCreateRequestOneOfTypeEnum_expense =
    const RecurringCreateRequestOneOfTypeEnum._('expense');

RecurringCreateRequestOneOfTypeEnum
    _$recurringCreateRequestOneOfTypeEnumValueOf(String name) {
  switch (name) {
    case 'income':
      return _$recurringCreateRequestOneOfTypeEnum_income;
    case 'expense':
      return _$recurringCreateRequestOneOfTypeEnum_expense;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestOneOfTypeEnum>
    _$recurringCreateRequestOneOfTypeEnumValues = BuiltSet<
        RecurringCreateRequestOneOfTypeEnum>(const <RecurringCreateRequestOneOfTypeEnum>[
  _$recurringCreateRequestOneOfTypeEnum_income,
  _$recurringCreateRequestOneOfTypeEnum_expense,
]);

const RecurringCreateRequestOneOfFrequencyEnum
    _$recurringCreateRequestOneOfFrequencyEnum_weekly =
    const RecurringCreateRequestOneOfFrequencyEnum._('weekly');
const RecurringCreateRequestOneOfFrequencyEnum
    _$recurringCreateRequestOneOfFrequencyEnum_monthly =
    const RecurringCreateRequestOneOfFrequencyEnum._('monthly');
const RecurringCreateRequestOneOfFrequencyEnum
    _$recurringCreateRequestOneOfFrequencyEnum_yearly =
    const RecurringCreateRequestOneOfFrequencyEnum._('yearly');

RecurringCreateRequestOneOfFrequencyEnum
    _$recurringCreateRequestOneOfFrequencyEnumValueOf(String name) {
  switch (name) {
    case 'weekly':
      return _$recurringCreateRequestOneOfFrequencyEnum_weekly;
    case 'monthly':
      return _$recurringCreateRequestOneOfFrequencyEnum_monthly;
    case 'yearly':
      return _$recurringCreateRequestOneOfFrequencyEnum_yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringCreateRequestOneOfFrequencyEnum>
    _$recurringCreateRequestOneOfFrequencyEnumValues = BuiltSet<
        RecurringCreateRequestOneOfFrequencyEnum>(const <RecurringCreateRequestOneOfFrequencyEnum>[
  _$recurringCreateRequestOneOfFrequencyEnum_weekly,
  _$recurringCreateRequestOneOfFrequencyEnum_monthly,
  _$recurringCreateRequestOneOfFrequencyEnum_yearly,
]);

Serializer<RecurringCreateRequestOneOfTypeEnum>
    _$recurringCreateRequestOneOfTypeEnumSerializer =
    _$RecurringCreateRequestOneOfTypeEnumSerializer();
Serializer<RecurringCreateRequestOneOfFrequencyEnum>
    _$recurringCreateRequestOneOfFrequencyEnumSerializer =
    _$RecurringCreateRequestOneOfFrequencyEnumSerializer();

class _$RecurringCreateRequestOneOfTypeEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestOneOfTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'income': 'income',
    'expense': 'expense',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'income': 'income',
    'expense': 'expense',
  };

  @override
  final Iterable<Type> types = const <Type>[
    RecurringCreateRequestOneOfTypeEnum
  ];
  @override
  final String wireName = 'RecurringCreateRequestOneOfTypeEnum';

  @override
  Object serialize(
          Serializers serializers, RecurringCreateRequestOneOfTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestOneOfTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestOneOfTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequestOneOfFrequencyEnumSerializer
    implements PrimitiveSerializer<RecurringCreateRequestOneOfFrequencyEnum> {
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
    RecurringCreateRequestOneOfFrequencyEnum
  ];
  @override
  final String wireName = 'RecurringCreateRequestOneOfFrequencyEnum';

  @override
  Object serialize(Serializers serializers,
          RecurringCreateRequestOneOfFrequencyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringCreateRequestOneOfFrequencyEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringCreateRequestOneOfFrequencyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringCreateRequestOneOf extends RecurringCreateRequestOneOf {
  @override
  final RecurringCreateRequestOneOfTypeEnum type;
  @override
  final String amount;
  @override
  final String accountId;
  @override
  final String categoryId;
  @override
  final RecurringCreateRequestOneOfFrequencyEnum frequency;
  @override
  final int? interval;
  @override
  final Date startsOn;
  @override
  final Date? endsOn;
  @override
  final String? note;

  factory _$RecurringCreateRequestOneOf(
          [void Function(RecurringCreateRequestOneOfBuilder)? updates]) =>
      (RecurringCreateRequestOneOfBuilder()..update(updates))._build();

  _$RecurringCreateRequestOneOf._(
      {required this.type,
      required this.amount,
      required this.accountId,
      required this.categoryId,
      required this.frequency,
      this.interval,
      required this.startsOn,
      this.endsOn,
      this.note})
      : super._();
  @override
  RecurringCreateRequestOneOf rebuild(
          void Function(RecurringCreateRequestOneOfBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringCreateRequestOneOfBuilder toBuilder() =>
      RecurringCreateRequestOneOfBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringCreateRequestOneOf &&
        type == other.type &&
        amount == other.amount &&
        accountId == other.accountId &&
        categoryId == other.categoryId &&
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
    _$hash = $jc(_$hash, categoryId.hashCode);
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
    return (newBuiltValueToStringHelper(r'RecurringCreateRequestOneOf')
          ..add('type', type)
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('categoryId', categoryId)
          ..add('frequency', frequency)
          ..add('interval', interval)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('note', note))
        .toString();
  }
}

class RecurringCreateRequestOneOfBuilder
    implements
        Builder<RecurringCreateRequestOneOf,
            RecurringCreateRequestOneOfBuilder> {
  _$RecurringCreateRequestOneOf? _$v;

  RecurringCreateRequestOneOfTypeEnum? _type;
  RecurringCreateRequestOneOfTypeEnum? get type => _$this._type;
  set type(RecurringCreateRequestOneOfTypeEnum? type) => _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  RecurringCreateRequestOneOfFrequencyEnum? _frequency;
  RecurringCreateRequestOneOfFrequencyEnum? get frequency => _$this._frequency;
  set frequency(RecurringCreateRequestOneOfFrequencyEnum? frequency) =>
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

  RecurringCreateRequestOneOfBuilder() {
    RecurringCreateRequestOneOf._defaults(this);
  }

  RecurringCreateRequestOneOfBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _amount = $v.amount;
      _accountId = $v.accountId;
      _categoryId = $v.categoryId;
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
  void replace(RecurringCreateRequestOneOf other) {
    _$v = other as _$RecurringCreateRequestOneOf;
  }

  @override
  void update(void Function(RecurringCreateRequestOneOfBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringCreateRequestOneOf build() => _build();

  _$RecurringCreateRequestOneOf _build() {
    final _$result = _$v ??
        _$RecurringCreateRequestOneOf._(
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RecurringCreateRequestOneOf', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'RecurringCreateRequestOneOf', 'amount'),
          accountId: BuiltValueNullFieldError.checkNotNull(
              accountId, r'RecurringCreateRequestOneOf', 'accountId'),
          categoryId: BuiltValueNullFieldError.checkNotNull(
              categoryId, r'RecurringCreateRequestOneOf', 'categoryId'),
          frequency: BuiltValueNullFieldError.checkNotNull(
              frequency, r'RecurringCreateRequestOneOf', 'frequency'),
          interval: interval,
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'RecurringCreateRequestOneOf', 'startsOn'),
          endsOn: endsOn,
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
