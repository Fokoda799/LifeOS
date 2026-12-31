// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_list200_response_habits_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_teal =
    const HabitsList200ResponseHabitsInnerColorEnum._('teal');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_blue =
    const HabitsList200ResponseHabitsInnerColorEnum._('blue');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_indigo =
    const HabitsList200ResponseHabitsInnerColorEnum._('indigo');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_purple =
    const HabitsList200ResponseHabitsInnerColorEnum._('purple');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_pink =
    const HabitsList200ResponseHabitsInnerColorEnum._('pink');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_red =
    const HabitsList200ResponseHabitsInnerColorEnum._('red');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_orange =
    const HabitsList200ResponseHabitsInnerColorEnum._('orange');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_amber =
    const HabitsList200ResponseHabitsInnerColorEnum._('amber');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_green =
    const HabitsList200ResponseHabitsInnerColorEnum._('green');
const HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnum_slate =
    const HabitsList200ResponseHabitsInnerColorEnum._('slate');

HabitsList200ResponseHabitsInnerColorEnum
    _$habitsList200ResponseHabitsInnerColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$habitsList200ResponseHabitsInnerColorEnum_teal;
    case 'blue':
      return _$habitsList200ResponseHabitsInnerColorEnum_blue;
    case 'indigo':
      return _$habitsList200ResponseHabitsInnerColorEnum_indigo;
    case 'purple':
      return _$habitsList200ResponseHabitsInnerColorEnum_purple;
    case 'pink':
      return _$habitsList200ResponseHabitsInnerColorEnum_pink;
    case 'red':
      return _$habitsList200ResponseHabitsInnerColorEnum_red;
    case 'orange':
      return _$habitsList200ResponseHabitsInnerColorEnum_orange;
    case 'amber':
      return _$habitsList200ResponseHabitsInnerColorEnum_amber;
    case 'green':
      return _$habitsList200ResponseHabitsInnerColorEnum_green;
    case 'slate':
      return _$habitsList200ResponseHabitsInnerColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<HabitsList200ResponseHabitsInnerColorEnum>
    _$habitsList200ResponseHabitsInnerColorEnumValues = BuiltSet<
        HabitsList200ResponseHabitsInnerColorEnum>(const <HabitsList200ResponseHabitsInnerColorEnum>[
  _$habitsList200ResponseHabitsInnerColorEnum_teal,
  _$habitsList200ResponseHabitsInnerColorEnum_blue,
  _$habitsList200ResponseHabitsInnerColorEnum_indigo,
  _$habitsList200ResponseHabitsInnerColorEnum_purple,
  _$habitsList200ResponseHabitsInnerColorEnum_pink,
  _$habitsList200ResponseHabitsInnerColorEnum_red,
  _$habitsList200ResponseHabitsInnerColorEnum_orange,
  _$habitsList200ResponseHabitsInnerColorEnum_amber,
  _$habitsList200ResponseHabitsInnerColorEnum_green,
  _$habitsList200ResponseHabitsInnerColorEnum_slate,
]);

Serializer<HabitsList200ResponseHabitsInnerColorEnum>
    _$habitsList200ResponseHabitsInnerColorEnumSerializer =
    _$HabitsList200ResponseHabitsInnerColorEnumSerializer();

class _$HabitsList200ResponseHabitsInnerColorEnumSerializer
    implements PrimitiveSerializer<HabitsList200ResponseHabitsInnerColorEnum> {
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
    HabitsList200ResponseHabitsInnerColorEnum
  ];
  @override
  final String wireName = 'HabitsList200ResponseHabitsInnerColorEnum';

  @override
  Object serialize(Serializers serializers,
          HabitsList200ResponseHabitsInnerColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HabitsList200ResponseHabitsInnerColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HabitsList200ResponseHabitsInnerColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$HabitsList200ResponseHabitsInner
    extends HabitsList200ResponseHabitsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final HabitsList200ResponseHabitsInnerColorEnum color;
  @override
  final BuiltList<int> days;
  @override
  final int streak;
  @override
  final int bestStreak;
  @override
  final bool doneToday;
  @override
  final BuiltList<Date> recentDone;
  @override
  final DateTime createdAt;

  factory _$HabitsList200ResponseHabitsInner(
          [void Function(HabitsList200ResponseHabitsInnerBuilder)? updates]) =>
      (HabitsList200ResponseHabitsInnerBuilder()..update(updates))._build();

  _$HabitsList200ResponseHabitsInner._(
      {required this.id,
      required this.name,
      required this.color,
      required this.days,
      required this.streak,
      required this.bestStreak,
      required this.doneToday,
      required this.recentDone,
      required this.createdAt})
      : super._();
  @override
  HabitsList200ResponseHabitsInner rebuild(
          void Function(HabitsList200ResponseHabitsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HabitsList200ResponseHabitsInnerBuilder toBuilder() =>
      HabitsList200ResponseHabitsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HabitsList200ResponseHabitsInner &&
        id == other.id &&
        name == other.name &&
        color == other.color &&
        days == other.days &&
        streak == other.streak &&
        bestStreak == other.bestStreak &&
        doneToday == other.doneToday &&
        recentDone == other.recentDone &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, days.hashCode);
    _$hash = $jc(_$hash, streak.hashCode);
    _$hash = $jc(_$hash, bestStreak.hashCode);
    _$hash = $jc(_$hash, doneToday.hashCode);
    _$hash = $jc(_$hash, recentDone.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HabitsList200ResponseHabitsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('color', color)
          ..add('days', days)
          ..add('streak', streak)
          ..add('bestStreak', bestStreak)
          ..add('doneToday', doneToday)
          ..add('recentDone', recentDone)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class HabitsList200ResponseHabitsInnerBuilder
    implements
        Builder<HabitsList200ResponseHabitsInner,
            HabitsList200ResponseHabitsInnerBuilder> {
  _$HabitsList200ResponseHabitsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  HabitsList200ResponseHabitsInnerColorEnum? _color;
  HabitsList200ResponseHabitsInnerColorEnum? get color => _$this._color;
  set color(HabitsList200ResponseHabitsInnerColorEnum? color) =>
      _$this._color = color;

  ListBuilder<int>? _days;
  ListBuilder<int> get days => _$this._days ??= ListBuilder<int>();
  set days(ListBuilder<int>? days) => _$this._days = days;

  int? _streak;
  int? get streak => _$this._streak;
  set streak(int? streak) => _$this._streak = streak;

  int? _bestStreak;
  int? get bestStreak => _$this._bestStreak;
  set bestStreak(int? bestStreak) => _$this._bestStreak = bestStreak;

  bool? _doneToday;
  bool? get doneToday => _$this._doneToday;
  set doneToday(bool? doneToday) => _$this._doneToday = doneToday;

  ListBuilder<Date>? _recentDone;
  ListBuilder<Date> get recentDone =>
      _$this._recentDone ??= ListBuilder<Date>();
  set recentDone(ListBuilder<Date>? recentDone) =>
      _$this._recentDone = recentDone;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  HabitsList200ResponseHabitsInnerBuilder() {
    HabitsList200ResponseHabitsInner._defaults(this);
  }

  HabitsList200ResponseHabitsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _color = $v.color;
      _days = $v.days.toBuilder();
      _streak = $v.streak;
      _bestStreak = $v.bestStreak;
      _doneToday = $v.doneToday;
      _recentDone = $v.recentDone.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HabitsList200ResponseHabitsInner other) {
    _$v = other as _$HabitsList200ResponseHabitsInner;
  }

  @override
  void update(void Function(HabitsList200ResponseHabitsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HabitsList200ResponseHabitsInner build() => _build();

  _$HabitsList200ResponseHabitsInner _build() {
    _$HabitsList200ResponseHabitsInner _$result;
    try {
      _$result = _$v ??
          _$HabitsList200ResponseHabitsInner._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'HabitsList200ResponseHabitsInner', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'HabitsList200ResponseHabitsInner', 'name'),
            color: BuiltValueNullFieldError.checkNotNull(
                color, r'HabitsList200ResponseHabitsInner', 'color'),
            days: days.build(),
            streak: BuiltValueNullFieldError.checkNotNull(
                streak, r'HabitsList200ResponseHabitsInner', 'streak'),
            bestStreak: BuiltValueNullFieldError.checkNotNull(
                bestStreak, r'HabitsList200ResponseHabitsInner', 'bestStreak'),
            doneToday: BuiltValueNullFieldError.checkNotNull(
                doneToday, r'HabitsList200ResponseHabitsInner', 'doneToday'),
            recentDone: recentDone.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(
                createdAt, r'HabitsList200ResponseHabitsInner', 'createdAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'days';
        days.build();

        _$failedField = 'recentDone';
        recentDone.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'HabitsList200ResponseHabitsInner', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
