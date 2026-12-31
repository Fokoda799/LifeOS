// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_contributions200_response_contributions_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GoalsContributions200ResponseContributionsInnerKindEnum
    _$goalsContributions200ResponseContributionsInnerKindEnum_deposit =
    const GoalsContributions200ResponseContributionsInnerKindEnum._('deposit');
const GoalsContributions200ResponseContributionsInnerKindEnum
    _$goalsContributions200ResponseContributionsInnerKindEnum_withdrawal =
    const GoalsContributions200ResponseContributionsInnerKindEnum._(
        'withdrawal');

GoalsContributions200ResponseContributionsInnerKindEnum
    _$goalsContributions200ResponseContributionsInnerKindEnumValueOf(
        String name) {
  switch (name) {
    case 'deposit':
      return _$goalsContributions200ResponseContributionsInnerKindEnum_deposit;
    case 'withdrawal':
      return _$goalsContributions200ResponseContributionsInnerKindEnum_withdrawal;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GoalsContributions200ResponseContributionsInnerKindEnum>
    _$goalsContributions200ResponseContributionsInnerKindEnumValues = BuiltSet<
        GoalsContributions200ResponseContributionsInnerKindEnum>(const <GoalsContributions200ResponseContributionsInnerKindEnum>[
  _$goalsContributions200ResponseContributionsInnerKindEnum_deposit,
  _$goalsContributions200ResponseContributionsInnerKindEnum_withdrawal,
]);

Serializer<GoalsContributions200ResponseContributionsInnerKindEnum>
    _$goalsContributions200ResponseContributionsInnerKindEnumSerializer =
    _$GoalsContributions200ResponseContributionsInnerKindEnumSerializer();

class _$GoalsContributions200ResponseContributionsInnerKindEnumSerializer
    implements
        PrimitiveSerializer<
            GoalsContributions200ResponseContributionsInnerKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'deposit': 'deposit',
    'withdrawal': 'withdrawal',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'deposit': 'deposit',
    'withdrawal': 'withdrawal',
  };

  @override
  final Iterable<Type> types = const <Type>[
    GoalsContributions200ResponseContributionsInnerKindEnum
  ];
  @override
  final String wireName =
      'GoalsContributions200ResponseContributionsInnerKindEnum';

  @override
  Object serialize(Serializers serializers,
          GoalsContributions200ResponseContributionsInnerKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GoalsContributions200ResponseContributionsInnerKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GoalsContributions200ResponseContributionsInnerKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$GoalsContributions200ResponseContributionsInner
    extends GoalsContributions200ResponseContributionsInner {
  @override
  final String id;
  @override
  final String goalId;
  @override
  final GoalsContributions200ResponseContributionsInnerKindEnum kind;
  @override
  final String amount;
  @override
  final Date date;
  @override
  final String? note;
  @override
  final DateTime createdAt;

  factory _$GoalsContributions200ResponseContributionsInner(
          [void Function(
                  GoalsContributions200ResponseContributionsInnerBuilder)?
              updates]) =>
      (GoalsContributions200ResponseContributionsInnerBuilder()
            ..update(updates))
          ._build();

  _$GoalsContributions200ResponseContributionsInner._(
      {required this.id,
      required this.goalId,
      required this.kind,
      required this.amount,
      required this.date,
      this.note,
      required this.createdAt})
      : super._();
  @override
  GoalsContributions200ResponseContributionsInner rebuild(
          void Function(GoalsContributions200ResponseContributionsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsContributions200ResponseContributionsInnerBuilder toBuilder() =>
      GoalsContributions200ResponseContributionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsContributions200ResponseContributionsInner &&
        id == other.id &&
        goalId == other.goalId &&
        kind == other.kind &&
        amount == other.amount &&
        date == other.date &&
        note == other.note &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, goalId.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'GoalsContributions200ResponseContributionsInner')
          ..add('id', id)
          ..add('goalId', goalId)
          ..add('kind', kind)
          ..add('amount', amount)
          ..add('date', date)
          ..add('note', note)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GoalsContributions200ResponseContributionsInnerBuilder
    implements
        Builder<GoalsContributions200ResponseContributionsInner,
            GoalsContributions200ResponseContributionsInnerBuilder> {
  _$GoalsContributions200ResponseContributionsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _goalId;
  String? get goalId => _$this._goalId;
  set goalId(String? goalId) => _$this._goalId = goalId;

  GoalsContributions200ResponseContributionsInnerKindEnum? _kind;
  GoalsContributions200ResponseContributionsInnerKindEnum? get kind =>
      _$this._kind;
  set kind(GoalsContributions200ResponseContributionsInnerKindEnum? kind) =>
      _$this._kind = kind;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  GoalsContributions200ResponseContributionsInnerBuilder() {
    GoalsContributions200ResponseContributionsInner._defaults(this);
  }

  GoalsContributions200ResponseContributionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _goalId = $v.goalId;
      _kind = $v.kind;
      _amount = $v.amount;
      _date = $v.date;
      _note = $v.note;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsContributions200ResponseContributionsInner other) {
    _$v = other as _$GoalsContributions200ResponseContributionsInner;
  }

  @override
  void update(
      void Function(GoalsContributions200ResponseContributionsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsContributions200ResponseContributionsInner build() => _build();

  _$GoalsContributions200ResponseContributionsInner _build() {
    final _$result = _$v ??
        _$GoalsContributions200ResponseContributionsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GoalsContributions200ResponseContributionsInner', 'id'),
          goalId: BuiltValueNullFieldError.checkNotNull(goalId,
              r'GoalsContributions200ResponseContributionsInner', 'goalId'),
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'GoalsContributions200ResponseContributionsInner', 'kind'),
          amount: BuiltValueNullFieldError.checkNotNull(amount,
              r'GoalsContributions200ResponseContributionsInner', 'amount'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'GoalsContributions200ResponseContributionsInner', 'date'),
          note: note,
          createdAt: BuiltValueNullFieldError.checkNotNull(createdAt,
              r'GoalsContributions200ResponseContributionsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
