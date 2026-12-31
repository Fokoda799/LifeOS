// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_list200_response_goals_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_teal =
    const GoalsList200ResponseGoalsInnerColorEnum._('teal');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_blue =
    const GoalsList200ResponseGoalsInnerColorEnum._('blue');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_indigo =
    const GoalsList200ResponseGoalsInnerColorEnum._('indigo');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_purple =
    const GoalsList200ResponseGoalsInnerColorEnum._('purple');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_pink =
    const GoalsList200ResponseGoalsInnerColorEnum._('pink');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_red =
    const GoalsList200ResponseGoalsInnerColorEnum._('red');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_orange =
    const GoalsList200ResponseGoalsInnerColorEnum._('orange');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_amber =
    const GoalsList200ResponseGoalsInnerColorEnum._('amber');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_green =
    const GoalsList200ResponseGoalsInnerColorEnum._('green');
const GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnum_slate =
    const GoalsList200ResponseGoalsInnerColorEnum._('slate');

GoalsList200ResponseGoalsInnerColorEnum
    _$goalsList200ResponseGoalsInnerColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$goalsList200ResponseGoalsInnerColorEnum_teal;
    case 'blue':
      return _$goalsList200ResponseGoalsInnerColorEnum_blue;
    case 'indigo':
      return _$goalsList200ResponseGoalsInnerColorEnum_indigo;
    case 'purple':
      return _$goalsList200ResponseGoalsInnerColorEnum_purple;
    case 'pink':
      return _$goalsList200ResponseGoalsInnerColorEnum_pink;
    case 'red':
      return _$goalsList200ResponseGoalsInnerColorEnum_red;
    case 'orange':
      return _$goalsList200ResponseGoalsInnerColorEnum_orange;
    case 'amber':
      return _$goalsList200ResponseGoalsInnerColorEnum_amber;
    case 'green':
      return _$goalsList200ResponseGoalsInnerColorEnum_green;
    case 'slate':
      return _$goalsList200ResponseGoalsInnerColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GoalsList200ResponseGoalsInnerColorEnum>
    _$goalsList200ResponseGoalsInnerColorEnumValues = BuiltSet<
        GoalsList200ResponseGoalsInnerColorEnum>(const <GoalsList200ResponseGoalsInnerColorEnum>[
  _$goalsList200ResponseGoalsInnerColorEnum_teal,
  _$goalsList200ResponseGoalsInnerColorEnum_blue,
  _$goalsList200ResponseGoalsInnerColorEnum_indigo,
  _$goalsList200ResponseGoalsInnerColorEnum_purple,
  _$goalsList200ResponseGoalsInnerColorEnum_pink,
  _$goalsList200ResponseGoalsInnerColorEnum_red,
  _$goalsList200ResponseGoalsInnerColorEnum_orange,
  _$goalsList200ResponseGoalsInnerColorEnum_amber,
  _$goalsList200ResponseGoalsInnerColorEnum_green,
  _$goalsList200ResponseGoalsInnerColorEnum_slate,
]);

Serializer<GoalsList200ResponseGoalsInnerColorEnum>
    _$goalsList200ResponseGoalsInnerColorEnumSerializer =
    _$GoalsList200ResponseGoalsInnerColorEnumSerializer();

class _$GoalsList200ResponseGoalsInnerColorEnumSerializer
    implements PrimitiveSerializer<GoalsList200ResponseGoalsInnerColorEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'teal': 'teal',
    'blue': 'blue',
    'indigo': 'indigo',
    'purple': 'purple',
    'pink': 'pink',
    'red': 'red',
    'orange': 'orange',
    'amber': 'amber',
    'green': 'green',
    'slate': 'slate',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'teal': 'teal',
    'blue': 'blue',
    'indigo': 'indigo',
    'purple': 'purple',
    'pink': 'pink',
    'red': 'red',
    'orange': 'orange',
    'amber': 'amber',
    'green': 'green',
    'slate': 'slate',
  };

  @override
  final Iterable<Type> types = const <Type>[
    GoalsList200ResponseGoalsInnerColorEnum
  ];
  @override
  final String wireName = 'GoalsList200ResponseGoalsInnerColorEnum';

  @override
  Object serialize(Serializers serializers,
          GoalsList200ResponseGoalsInnerColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GoalsList200ResponseGoalsInnerColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GoalsList200ResponseGoalsInnerColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$GoalsList200ResponseGoalsInner extends GoalsList200ResponseGoalsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final String icon;
  @override
  final GoalsList200ResponseGoalsInnerColorEnum color;
  @override
  final String currency;
  @override
  final String targetAmount;
  @override
  final String saved;
  @override
  final Date? deadline;
  @override
  final DateTime? archivedAt;
  @override
  final DateTime createdAt;

  factory _$GoalsList200ResponseGoalsInner(
          [void Function(GoalsList200ResponseGoalsInnerBuilder)? updates]) =>
      (GoalsList200ResponseGoalsInnerBuilder()..update(updates))._build();

  _$GoalsList200ResponseGoalsInner._(
      {required this.id,
      required this.name,
      required this.icon,
      required this.color,
      required this.currency,
      required this.targetAmount,
      required this.saved,
      this.deadline,
      this.archivedAt,
      required this.createdAt})
      : super._();
  @override
  GoalsList200ResponseGoalsInner rebuild(
          void Function(GoalsList200ResponseGoalsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsList200ResponseGoalsInnerBuilder toBuilder() =>
      GoalsList200ResponseGoalsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsList200ResponseGoalsInner &&
        id == other.id &&
        name == other.name &&
        icon == other.icon &&
        color == other.color &&
        currency == other.currency &&
        targetAmount == other.targetAmount &&
        saved == other.saved &&
        deadline == other.deadline &&
        archivedAt == other.archivedAt &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, targetAmount.hashCode);
    _$hash = $jc(_$hash, saved.hashCode);
    _$hash = $jc(_$hash, deadline.hashCode);
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsList200ResponseGoalsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color)
          ..add('currency', currency)
          ..add('targetAmount', targetAmount)
          ..add('saved', saved)
          ..add('deadline', deadline)
          ..add('archivedAt', archivedAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class GoalsList200ResponseGoalsInnerBuilder
    implements
        Builder<GoalsList200ResponseGoalsInner,
            GoalsList200ResponseGoalsInnerBuilder> {
  _$GoalsList200ResponseGoalsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  GoalsList200ResponseGoalsInnerColorEnum? _color;
  GoalsList200ResponseGoalsInnerColorEnum? get color => _$this._color;
  set color(GoalsList200ResponseGoalsInnerColorEnum? color) =>
      _$this._color = color;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _targetAmount;
  String? get targetAmount => _$this._targetAmount;
  set targetAmount(String? targetAmount) => _$this._targetAmount = targetAmount;

  String? _saved;
  String? get saved => _$this._saved;
  set saved(String? saved) => _$this._saved = saved;

  Date? _deadline;
  Date? get deadline => _$this._deadline;
  set deadline(Date? deadline) => _$this._deadline = deadline;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  GoalsList200ResponseGoalsInnerBuilder() {
    GoalsList200ResponseGoalsInner._defaults(this);
  }

  GoalsList200ResponseGoalsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _currency = $v.currency;
      _targetAmount = $v.targetAmount;
      _saved = $v.saved;
      _deadline = $v.deadline;
      _archivedAt = $v.archivedAt;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsList200ResponseGoalsInner other) {
    _$v = other as _$GoalsList200ResponseGoalsInner;
  }

  @override
  void update(void Function(GoalsList200ResponseGoalsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsList200ResponseGoalsInner build() => _build();

  _$GoalsList200ResponseGoalsInner _build() {
    final _$result = _$v ??
        _$GoalsList200ResponseGoalsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'GoalsList200ResponseGoalsInner', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'GoalsList200ResponseGoalsInner', 'name'),
          icon: BuiltValueNullFieldError.checkNotNull(
              icon, r'GoalsList200ResponseGoalsInner', 'icon'),
          color: BuiltValueNullFieldError.checkNotNull(
              color, r'GoalsList200ResponseGoalsInner', 'color'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'GoalsList200ResponseGoalsInner', 'currency'),
          targetAmount: BuiltValueNullFieldError.checkNotNull(
              targetAmount, r'GoalsList200ResponseGoalsInner', 'targetAmount'),
          saved: BuiltValueNullFieldError.checkNotNull(
              saved, r'GoalsList200ResponseGoalsInner', 'saved'),
          deadline: deadline,
          archivedAt: archivedAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'GoalsList200ResponseGoalsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
