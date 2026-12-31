// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_add_contribution_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GoalsAddContributionRequestKindEnum
    _$goalsAddContributionRequestKindEnum_deposit =
    const GoalsAddContributionRequestKindEnum._('deposit');
const GoalsAddContributionRequestKindEnum
    _$goalsAddContributionRequestKindEnum_withdrawal =
    const GoalsAddContributionRequestKindEnum._('withdrawal');

GoalsAddContributionRequestKindEnum
    _$goalsAddContributionRequestKindEnumValueOf(String name) {
  switch (name) {
    case 'deposit':
      return _$goalsAddContributionRequestKindEnum_deposit;
    case 'withdrawal':
      return _$goalsAddContributionRequestKindEnum_withdrawal;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GoalsAddContributionRequestKindEnum>
    _$goalsAddContributionRequestKindEnumValues = BuiltSet<
        GoalsAddContributionRequestKindEnum>(const <GoalsAddContributionRequestKindEnum>[
  _$goalsAddContributionRequestKindEnum_deposit,
  _$goalsAddContributionRequestKindEnum_withdrawal,
]);

Serializer<GoalsAddContributionRequestKindEnum>
    _$goalsAddContributionRequestKindEnumSerializer =
    _$GoalsAddContributionRequestKindEnumSerializer();

class _$GoalsAddContributionRequestKindEnumSerializer
    implements PrimitiveSerializer<GoalsAddContributionRequestKindEnum> {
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
    GoalsAddContributionRequestKindEnum
  ];
  @override
  final String wireName = 'GoalsAddContributionRequestKindEnum';

  @override
  Object serialize(
          Serializers serializers, GoalsAddContributionRequestKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GoalsAddContributionRequestKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GoalsAddContributionRequestKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$GoalsAddContributionRequest extends GoalsAddContributionRequest {
  @override
  final GoalsAddContributionRequestKindEnum kind;
  @override
  final String amount;
  @override
  final Date date;
  @override
  final String? note;

  factory _$GoalsAddContributionRequest(
          [void Function(GoalsAddContributionRequestBuilder)? updates]) =>
      (GoalsAddContributionRequestBuilder()..update(updates))._build();

  _$GoalsAddContributionRequest._(
      {required this.kind, required this.amount, required this.date, this.note})
      : super._();
  @override
  GoalsAddContributionRequest rebuild(
          void Function(GoalsAddContributionRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsAddContributionRequestBuilder toBuilder() =>
      GoalsAddContributionRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsAddContributionRequest &&
        kind == other.kind &&
        amount == other.amount &&
        date == other.date &&
        note == other.note;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsAddContributionRequest')
          ..add('kind', kind)
          ..add('amount', amount)
          ..add('date', date)
          ..add('note', note))
        .toString();
  }
}

class GoalsAddContributionRequestBuilder
    implements
        Builder<GoalsAddContributionRequest,
            GoalsAddContributionRequestBuilder> {
  _$GoalsAddContributionRequest? _$v;

  GoalsAddContributionRequestKindEnum? _kind;
  GoalsAddContributionRequestKindEnum? get kind => _$this._kind;
  set kind(GoalsAddContributionRequestKindEnum? kind) => _$this._kind = kind;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  GoalsAddContributionRequestBuilder() {
    GoalsAddContributionRequest._defaults(this);
  }

  GoalsAddContributionRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _kind = $v.kind;
      _amount = $v.amount;
      _date = $v.date;
      _note = $v.note;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsAddContributionRequest other) {
    _$v = other as _$GoalsAddContributionRequest;
  }

  @override
  void update(void Function(GoalsAddContributionRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsAddContributionRequest build() => _build();

  _$GoalsAddContributionRequest _build() {
    final _$result = _$v ??
        _$GoalsAddContributionRequest._(
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'GoalsAddContributionRequest', 'kind'),
          amount: BuiltValueNullFieldError.checkNotNull(
              amount, r'GoalsAddContributionRequest', 'amount'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'GoalsAddContributionRequest', 'date'),
          note: note,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
