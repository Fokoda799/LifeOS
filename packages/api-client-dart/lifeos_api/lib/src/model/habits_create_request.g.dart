// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_teal =
    const HabitsCreateRequestColorEnum._('teal');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_blue =
    const HabitsCreateRequestColorEnum._('blue');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_indigo =
    const HabitsCreateRequestColorEnum._('indigo');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_purple =
    const HabitsCreateRequestColorEnum._('purple');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_pink =
    const HabitsCreateRequestColorEnum._('pink');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_red =
    const HabitsCreateRequestColorEnum._('red');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_orange =
    const HabitsCreateRequestColorEnum._('orange');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_amber =
    const HabitsCreateRequestColorEnum._('amber');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_green =
    const HabitsCreateRequestColorEnum._('green');
const HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnum_slate =
    const HabitsCreateRequestColorEnum._('slate');

HabitsCreateRequestColorEnum _$habitsCreateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$habitsCreateRequestColorEnum_teal;
    case 'blue':
      return _$habitsCreateRequestColorEnum_blue;
    case 'indigo':
      return _$habitsCreateRequestColorEnum_indigo;
    case 'purple':
      return _$habitsCreateRequestColorEnum_purple;
    case 'pink':
      return _$habitsCreateRequestColorEnum_pink;
    case 'red':
      return _$habitsCreateRequestColorEnum_red;
    case 'orange':
      return _$habitsCreateRequestColorEnum_orange;
    case 'amber':
      return _$habitsCreateRequestColorEnum_amber;
    case 'green':
      return _$habitsCreateRequestColorEnum_green;
    case 'slate':
      return _$habitsCreateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<HabitsCreateRequestColorEnum>
    _$habitsCreateRequestColorEnumValues =
    BuiltSet<HabitsCreateRequestColorEnum>(const <HabitsCreateRequestColorEnum>[
  _$habitsCreateRequestColorEnum_teal,
  _$habitsCreateRequestColorEnum_blue,
  _$habitsCreateRequestColorEnum_indigo,
  _$habitsCreateRequestColorEnum_purple,
  _$habitsCreateRequestColorEnum_pink,
  _$habitsCreateRequestColorEnum_red,
  _$habitsCreateRequestColorEnum_orange,
  _$habitsCreateRequestColorEnum_amber,
  _$habitsCreateRequestColorEnum_green,
  _$habitsCreateRequestColorEnum_slate,
]);

Serializer<HabitsCreateRequestColorEnum>
    _$habitsCreateRequestColorEnumSerializer =
    _$HabitsCreateRequestColorEnumSerializer();

class _$HabitsCreateRequestColorEnumSerializer
    implements PrimitiveSerializer<HabitsCreateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[HabitsCreateRequestColorEnum];
  @override
  final String wireName = 'HabitsCreateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, HabitsCreateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  HabitsCreateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      HabitsCreateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$HabitsCreateRequest extends HabitsCreateRequest {
  @override
  final String name;
  @override
  final HabitsCreateRequestColorEnum? color;
  @override
  final BuiltList<int>? days;

  factory _$HabitsCreateRequest(
          [void Function(HabitsCreateRequestBuilder)? updates]) =>
      (HabitsCreateRequestBuilder()..update(updates))._build();

  _$HabitsCreateRequest._({required this.name, this.color, this.days})
      : super._();
  @override
  HabitsCreateRequest rebuild(
          void Function(HabitsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HabitsCreateRequestBuilder toBuilder() =>
      HabitsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HabitsCreateRequest &&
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
    return (newBuiltValueToStringHelper(r'HabitsCreateRequest')
          ..add('name', name)
          ..add('color', color)
          ..add('days', days))
        .toString();
  }
}

class HabitsCreateRequestBuilder
    implements Builder<HabitsCreateRequest, HabitsCreateRequestBuilder> {
  _$HabitsCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  HabitsCreateRequestColorEnum? _color;
  HabitsCreateRequestColorEnum? get color => _$this._color;
  set color(HabitsCreateRequestColorEnum? color) => _$this._color = color;

  ListBuilder<int>? _days;
  ListBuilder<int> get days => _$this._days ??= ListBuilder<int>();
  set days(ListBuilder<int>? days) => _$this._days = days;

  HabitsCreateRequestBuilder() {
    HabitsCreateRequest._defaults(this);
  }

  HabitsCreateRequestBuilder get _$this {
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
  void replace(HabitsCreateRequest other) {
    _$v = other as _$HabitsCreateRequest;
  }

  @override
  void update(void Function(HabitsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HabitsCreateRequest build() => _build();

  _$HabitsCreateRequest _build() {
    _$HabitsCreateRequest _$result;
    try {
      _$result = _$v ??
          _$HabitsCreateRequest._(
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'HabitsCreateRequest', 'name'),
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
            r'HabitsCreateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
