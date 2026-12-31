// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_list200_response_recurring_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const RecurringList200ResponseRecurringInnerTypeEnum
    _$recurringList200ResponseRecurringInnerTypeEnum_income =
    const RecurringList200ResponseRecurringInnerTypeEnum._('income');
const RecurringList200ResponseRecurringInnerTypeEnum
    _$recurringList200ResponseRecurringInnerTypeEnum_expense =
    const RecurringList200ResponseRecurringInnerTypeEnum._('expense');
const RecurringList200ResponseRecurringInnerTypeEnum
    _$recurringList200ResponseRecurringInnerTypeEnum_transfer =
    const RecurringList200ResponseRecurringInnerTypeEnum._('transfer');

RecurringList200ResponseRecurringInnerTypeEnum
    _$recurringList200ResponseRecurringInnerTypeEnumValueOf(String name) {
  switch (name) {
    case 'income':
      return _$recurringList200ResponseRecurringInnerTypeEnum_income;
    case 'expense':
      return _$recurringList200ResponseRecurringInnerTypeEnum_expense;
    case 'transfer':
      return _$recurringList200ResponseRecurringInnerTypeEnum_transfer;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringList200ResponseRecurringInnerTypeEnum>
    _$recurringList200ResponseRecurringInnerTypeEnumValues = BuiltSet<
        RecurringList200ResponseRecurringInnerTypeEnum>(const <RecurringList200ResponseRecurringInnerTypeEnum>[
  _$recurringList200ResponseRecurringInnerTypeEnum_income,
  _$recurringList200ResponseRecurringInnerTypeEnum_expense,
  _$recurringList200ResponseRecurringInnerTypeEnum_transfer,
]);

const RecurringList200ResponseRecurringInnerFrequencyEnum
    _$recurringList200ResponseRecurringInnerFrequencyEnum_weekly =
    const RecurringList200ResponseRecurringInnerFrequencyEnum._('weekly');
const RecurringList200ResponseRecurringInnerFrequencyEnum
    _$recurringList200ResponseRecurringInnerFrequencyEnum_monthly =
    const RecurringList200ResponseRecurringInnerFrequencyEnum._('monthly');
const RecurringList200ResponseRecurringInnerFrequencyEnum
    _$recurringList200ResponseRecurringInnerFrequencyEnum_yearly =
    const RecurringList200ResponseRecurringInnerFrequencyEnum._('yearly');

RecurringList200ResponseRecurringInnerFrequencyEnum
    _$recurringList200ResponseRecurringInnerFrequencyEnumValueOf(String name) {
  switch (name) {
    case 'weekly':
      return _$recurringList200ResponseRecurringInnerFrequencyEnum_weekly;
    case 'monthly':
      return _$recurringList200ResponseRecurringInnerFrequencyEnum_monthly;
    case 'yearly':
      return _$recurringList200ResponseRecurringInnerFrequencyEnum_yearly;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<RecurringList200ResponseRecurringInnerFrequencyEnum>
    _$recurringList200ResponseRecurringInnerFrequencyEnumValues = BuiltSet<
        RecurringList200ResponseRecurringInnerFrequencyEnum>(const <RecurringList200ResponseRecurringInnerFrequencyEnum>[
  _$recurringList200ResponseRecurringInnerFrequencyEnum_weekly,
  _$recurringList200ResponseRecurringInnerFrequencyEnum_monthly,
  _$recurringList200ResponseRecurringInnerFrequencyEnum_yearly,
]);

Serializer<RecurringList200ResponseRecurringInnerTypeEnum>
    _$recurringList200ResponseRecurringInnerTypeEnumSerializer =
    _$RecurringList200ResponseRecurringInnerTypeEnumSerializer();
Serializer<RecurringList200ResponseRecurringInnerFrequencyEnum>
    _$recurringList200ResponseRecurringInnerFrequencyEnumSerializer =
    _$RecurringList200ResponseRecurringInnerFrequencyEnumSerializer();

class _$RecurringList200ResponseRecurringInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<RecurringList200ResponseRecurringInnerTypeEnum> {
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
  final Iterable<Type> types = const <Type>[
    RecurringList200ResponseRecurringInnerTypeEnum
  ];
  @override
  final String wireName = 'RecurringList200ResponseRecurringInnerTypeEnum';

  @override
  Object serialize(Serializers serializers,
          RecurringList200ResponseRecurringInnerTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringList200ResponseRecurringInnerTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringList200ResponseRecurringInnerTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringList200ResponseRecurringInnerFrequencyEnumSerializer
    implements
        PrimitiveSerializer<
            RecurringList200ResponseRecurringInnerFrequencyEnum> {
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
    RecurringList200ResponseRecurringInnerFrequencyEnum
  ];
  @override
  final String wireName = 'RecurringList200ResponseRecurringInnerFrequencyEnum';

  @override
  Object serialize(Serializers serializers,
          RecurringList200ResponseRecurringInnerFrequencyEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  RecurringList200ResponseRecurringInnerFrequencyEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      RecurringList200ResponseRecurringInnerFrequencyEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$RecurringList200ResponseRecurringInner
    extends RecurringList200ResponseRecurringInner {
  @override
  final String id;
  @override
  final RecurringList200ResponseRecurringInnerTypeEnum type;
  @override
  final String amount;
  @override
  final String currency;
  @override
  final String accountId;
  @override
  final String? toAccountId;
  @override
  final String? categoryId;
  @override
  final String? note;
  @override
  final RecurringList200ResponseRecurringInnerFrequencyEnum frequency;
  @override
  final int interval;
  @override
  final Date startsOn;
  @override
  final Date? endsOn;
  @override
  final Date? nextRunOn;
  @override
  final bool paused;
  @override
  final DateTime createdAt;

  factory _$RecurringList200ResponseRecurringInner(
          [void Function(RecurringList200ResponseRecurringInnerBuilder)?
              updates]) =>
      (RecurringList200ResponseRecurringInnerBuilder()..update(updates))
          ._build();

  _$RecurringList200ResponseRecurringInner._(
      {required this.id,
      required this.type,
      required this.amount,
      required this.currency,
      required this.accountId,
      this.toAccountId,
      this.categoryId,
      this.note,
      required this.frequency,
      required this.interval,
      required this.startsOn,
      this.endsOn,
      this.nextRunOn,
      required this.paused,
      required this.createdAt})
      : super._();
  @override
  RecurringList200ResponseRecurringInner rebuild(
          void Function(RecurringList200ResponseRecurringInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringList200ResponseRecurringInnerBuilder toBuilder() =>
      RecurringList200ResponseRecurringInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringList200ResponseRecurringInner &&
        id == other.id &&
        type == other.type &&
        amount == other.amount &&
        currency == other.currency &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        categoryId == other.categoryId &&
        note == other.note &&
        frequency == other.frequency &&
        interval == other.interval &&
        startsOn == other.startsOn &&
        endsOn == other.endsOn &&
        nextRunOn == other.nextRunOn &&
        paused == other.paused &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, frequency.hashCode);
    _$hash = $jc(_$hash, interval.hashCode);
    _$hash = $jc(_$hash, startsOn.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, nextRunOn.hashCode);
    _$hash = $jc(_$hash, paused.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'RecurringList200ResponseRecurringInner')
          ..add('id', id)
          ..add('type', type)
          ..add('amount', amount)
          ..add('currency', currency)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('categoryId', categoryId)
          ..add('note', note)
          ..add('frequency', frequency)
          ..add('interval', interval)
          ..add('startsOn', startsOn)
          ..add('endsOn', endsOn)
          ..add('nextRunOn', nextRunOn)
          ..add('paused', paused)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class RecurringList200ResponseRecurringInnerBuilder
    implements
        Builder<RecurringList200ResponseRecurringInner,
            RecurringList200ResponseRecurringInnerBuilder> {
  _$RecurringList200ResponseRecurringInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  RecurringList200ResponseRecurringInnerTypeEnum? _type;
  RecurringList200ResponseRecurringInnerTypeEnum? get type => _$this._type;
  set type(RecurringList200ResponseRecurringInnerTypeEnum? type) =>
      _$this._type = type;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _toAccountId;
  String? get toAccountId => _$this._toAccountId;
  set toAccountId(String? toAccountId) => _$this._toAccountId = toAccountId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  RecurringList200ResponseRecurringInnerFrequencyEnum? _frequency;
  RecurringList200ResponseRecurringInnerFrequencyEnum? get frequency =>
      _$this._frequency;
  set frequency(
          RecurringList200ResponseRecurringInnerFrequencyEnum? frequency) =>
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

  Date? _nextRunOn;
  Date? get nextRunOn => _$this._nextRunOn;
  set nextRunOn(Date? nextRunOn) => _$this._nextRunOn = nextRunOn;

  bool? _paused;
  bool? get paused => _$this._paused;
  set paused(bool? paused) => _$this._paused = paused;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  RecurringList200ResponseRecurringInnerBuilder() {
    RecurringList200ResponseRecurringInner._defaults(this);
  }

  RecurringList200ResponseRecurringInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _type = $v.type;
      _amount = $v.amount;
      _currency = $v.currency;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _categoryId = $v.categoryId;
      _note = $v.note;
      _frequency = $v.frequency;
      _interval = $v.interval;
      _startsOn = $v.startsOn;
      _endsOn = $v.endsOn;
      _nextRunOn = $v.nextRunOn;
      _paused = $v.paused;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringList200ResponseRecurringInner other) {
    _$v = other as _$RecurringList200ResponseRecurringInner;
  }

  @override
  void update(
      void Function(RecurringList200ResponseRecurringInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringList200ResponseRecurringInner build() => _build();

  _$RecurringList200ResponseRecurringInner _build() {
    final _$result = _$v ??
        _$RecurringList200ResponseRecurringInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'RecurringList200ResponseRecurringInner', 'id'),
          type: BuiltValueNullFieldError.checkNotNull(
              type, r'RecurringList200ResponseRecurringInner', 'type'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'RecurringList200ResponseRecurringInner', 'amount'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'RecurringList200ResponseRecurringInner', 'currency'),
          accountId: BuiltValueNullFieldError.checkNotNull(accountId,
              r'RecurringList200ResponseRecurringInner', 'accountId'),
          toAccountId: toAccountId,
          categoryId: categoryId,
          note: note,
          frequency: BuiltValueNullFieldError.checkNotNull(frequency,
              r'RecurringList200ResponseRecurringInner', 'frequency'),
          interval: BuiltValueNullFieldError.checkNotNull(
              interval, r'RecurringList200ResponseRecurringInner', 'interval'),
          startsOn: BuiltValueNullFieldError.checkNotNull(
              startsOn, r'RecurringList200ResponseRecurringInner', 'startsOn'),
          endsOn: endsOn,
          nextRunOn: nextRunOn,
          paused: BuiltValueNullFieldError.checkNotNull(
              paused, r'RecurringList200ResponseRecurringInner', 'paused'),
          createdAt: BuiltValueNullFieldError.checkNotNull(createdAt,
              r'RecurringList200ResponseRecurringInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
