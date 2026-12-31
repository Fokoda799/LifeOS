// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_teal =
    const HabitsUpdateRequestColorEnum._('teal');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_blue =
    const HabitsUpdateRequestColorEnum._('blue');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_indigo =
    const HabitsUpdateRequestColorEnum._('indigo');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_purple =
    const HabitsUpdateRequestColorEnum._('purple');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_pink =
    const HabitsUpdateRequestColorEnum._('pink');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_red =
    const HabitsUpdateRequestColorEnum._('red');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_orange =
    const HabitsUpdateRequestColorEnum._('orange');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_amber =
    const HabitsUpdateRequestColorEnum._('amber');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_green =
    const HabitsUpdateRequestColorEnum._('green');
const HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnum_slate =
    const HabitsUpdateRequestColorEnum._('slate');

HabitsUpdateRequestColorEnum _$habitsUpdateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$habitsUpdateRequestColorEnum_teal;
    case 'blue':
      return _$habitsUpdateRequestColorEnum_blue;
    case 'indigo':
      return _$habitsUpdateRequestColorEnum_indigo;
    case 'purple':
      return _$habitsUpdateRequestColorEnum_purple;
    case 'pink':
      return _$habitsUpdateRequestColorEnum_pink;
    case 'red':
      return _$habitsUpdateRequestColorEnum_red;
    case 'orange':
      return _$habitsUpdateRequestColorEnum_orange;
    case 'amber':
      return _$habitsUpdateRequestColorEnum_amber;
    case 'green':
      return _$habitsUpdateRequestColorEnum_green;
    case 'slate':
      return _$habitsUpdateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<HabitsUpdateRequestColorEnum>
    _$habitsUpdateRequestColorEnumValues =
    BuiltSet<HabitsUpdateRequestColorEnum>(const <HabitsUpdateRequestColorEnum>[
  _$habitsUpdateRequestColorEnum_teal,
  _$habitsUpdateRequestColorEnum_blue,
  _$habitsUpdateRequestColorEnum_indigo,
  _$habitsUpdateRequestColorEnum_purple,
  _$habitsUpdateRequestColorEnum_pink,
  _$habitsUpdateRequestColorEnum_red,
  _$habitsUpdateRequestColorEnum_orange,
  _$habitsUpdateRequestColorEnum_amber,
  _$habitsUpdateRequestColorEnum_green,
  _$habitsUpdateRequestColorEnum_slate,
]);

Serializer<HabitsUpdateRequestColorEnum>
    _$habitsUpdateRequestColorEnumSerializer =
    _$HabitsUpdateRequestColorEnumSerializer();

class _$HabitsUpdateRequestColorEnumSerializer
    implements PrimitiveSerializer<HabitsUpdateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[HabitsUpdateRequestColorEnum];
  @override
  final String wireName = 'HabitsUpdateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, HabitsUpdateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HabitsUpdateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HabitsUpdateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$HabitsUpdateRequest extends HabitsUpdateRequest {
  @override
  final String? name;
  @override
  final HabitsUpdateRequestColorEnum? color;
  @override
  final BuiltList<int>? days;

  factory _$HabitsUpdateRequest(
          [void Function(HabitsUpdateRequestBuilder)? updates]) =>
      (HabitsUpdateRequestBuilder()..update(updates))._build();

  _$HabitsUpdateRequest._({this.name, this.color, this.days}) : super._();
  @override
  HabitsUpdateRequest rebuild(
          void Function(HabitsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HabitsUpdateRequestBuilder toBuilder() =>
      HabitsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HabitsUpdateRequest &&
        name == other.name &&
        color == other.color &&
        days == other.days;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, days.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HabitsUpdateRequest')
          ..add('name', name)
          ..add('color', color)
          ..add('days', days))
        .toString();
  }
}

class HabitsUpdateRequestBuilder
    implements Builder<HabitsUpdateRequest, HabitsUpdateRequestBuilder> {
  _$HabitsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  HabitsUpdateRequestColorEnum? _color;
  HabitsUpdateRequestColorEnum? get color => _$this._color;
  set color(HabitsUpdateRequestColorEnum? color) => _$this._color = color;

  ListBuilder<int>? _days;
  ListBuilder<int> get days => _$this._days ??= ListBuilder<int>();
  set days(ListBuilder<int>? days) => _$this._days = days;

  HabitsUpdateRequestBuilder() {
    HabitsUpdateRequest._defaults(this);
  }

  HabitsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _color = $v.color;
      _days = $v.days?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HabitsUpdateRequest other) {
    _$v = other as _$HabitsUpdateRequest;
  }

  @override
  void update(void Function(HabitsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HabitsUpdateRequest build() => _build();

  _$HabitsUpdateRequest _build() {
    _$HabitsUpdateRequest _$result;
    try {
      _$result = _$v ??
          _$HabitsUpdateRequest._(
            name: name,
            color: color,
            days: _days?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'days';
        _days?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'HabitsUpdateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
