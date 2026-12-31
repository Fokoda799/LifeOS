// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_teal =
    const GoalsUpdateRequestColorEnum._('teal');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_blue =
    const GoalsUpdateRequestColorEnum._('blue');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_indigo =
    const GoalsUpdateRequestColorEnum._('indigo');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_purple =
    const GoalsUpdateRequestColorEnum._('purple');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_pink =
    const GoalsUpdateRequestColorEnum._('pink');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_red =
    const GoalsUpdateRequestColorEnum._('red');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_orange =
    const GoalsUpdateRequestColorEnum._('orange');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_amber =
    const GoalsUpdateRequestColorEnum._('amber');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_green =
    const GoalsUpdateRequestColorEnum._('green');
const GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnum_slate =
    const GoalsUpdateRequestColorEnum._('slate');

GoalsUpdateRequestColorEnum _$goalsUpdateRequestColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$goalsUpdateRequestColorEnum_teal;
    case 'blue':
      return _$goalsUpdateRequestColorEnum_blue;
    case 'indigo':
      return _$goalsUpdateRequestColorEnum_indigo;
    case 'purple':
      return _$goalsUpdateRequestColorEnum_purple;
    case 'pink':
      return _$goalsUpdateRequestColorEnum_pink;
    case 'red':
      return _$goalsUpdateRequestColorEnum_red;
    case 'orange':
      return _$goalsUpdateRequestColorEnum_orange;
    case 'amber':
      return _$goalsUpdateRequestColorEnum_amber;
    case 'green':
      return _$goalsUpdateRequestColorEnum_green;
    case 'slate':
      return _$goalsUpdateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GoalsUpdateRequestColorEnum>
    _$goalsUpdateRequestColorEnumValues =
    BuiltSet<GoalsUpdateRequestColorEnum>(const <GoalsUpdateRequestColorEnum>[
  _$goalsUpdateRequestColorEnum_teal,
  _$goalsUpdateRequestColorEnum_blue,
  _$goalsUpdateRequestColorEnum_indigo,
  _$goalsUpdateRequestColorEnum_purple,
  _$goalsUpdateRequestColorEnum_pink,
  _$goalsUpdateRequestColorEnum_red,
  _$goalsUpdateRequestColorEnum_orange,
  _$goalsUpdateRequestColorEnum_amber,
  _$goalsUpdateRequestColorEnum_green,
  _$goalsUpdateRequestColorEnum_slate,
]);

Serializer<GoalsUpdateRequestColorEnum>
    _$goalsUpdateRequestColorEnumSerializer =
    _$GoalsUpdateRequestColorEnumSerializer();

class _$GoalsUpdateRequestColorEnumSerializer
    implements PrimitiveSerializer<GoalsUpdateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[GoalsUpdateRequestColorEnum];
  @override
  final String wireName = 'GoalsUpdateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, GoalsUpdateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GoalsUpdateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GoalsUpdateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$GoalsUpdateRequest extends GoalsUpdateRequest {
  @override
  final String? name;
  @override
  final String? icon;
  @override
  final GoalsUpdateRequestColorEnum? color;
  @override
  final String? targetAmount;
  @override
  final Date? deadline;
  @override
  final bool? archived;

  factory _$GoalsUpdateRequest(
          [void Function(GoalsUpdateRequestBuilder)? updates]) =>
      (GoalsUpdateRequestBuilder()..update(updates))._build();

  _$GoalsUpdateRequest._(
      {this.name,
      this.icon,
      this.color,
      this.targetAmount,
      this.deadline,
      this.archived})
      : super._();
  @override
  GoalsUpdateRequest rebuild(
          void Function(GoalsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsUpdateRequestBuilder toBuilder() =>
      GoalsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsUpdateRequest &&
        name == other.name &&
        icon == other.icon &&
        color == other.color &&
        targetAmount == other.targetAmount &&
        deadline == other.deadline &&
        archived == other.archived;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, targetAmount.hashCode);
    _$hash = $jc(_$hash, deadline.hashCode);
    _$hash = $jc(_$hash, archived.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsUpdateRequest')
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color)
          ..add('targetAmount', targetAmount)
          ..add('deadline', deadline)
          ..add('archived', archived))
        .toString();
  }
}

class GoalsUpdateRequestBuilder
    implements Builder<GoalsUpdateRequest, GoalsUpdateRequestBuilder> {
  _$GoalsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  GoalsUpdateRequestColorEnum? _color;
  GoalsUpdateRequestColorEnum? get color => _$this._color;
  set color(GoalsUpdateRequestColorEnum? color) => _$this._color = color;

  String? _targetAmount;
  String? get targetAmount => _$this._targetAmount;
  set targetAmount(String? targetAmount) => _$this._targetAmount = targetAmount;

  Date? _deadline;
  Date? get deadline => _$this._deadline;
  set deadline(Date? deadline) => _$this._deadline = deadline;

  bool? _archived;
  bool? get archived => _$this._archived;
  set archived(bool? archived) => _$this._archived = archived;

  GoalsUpdateRequestBuilder() {
    GoalsUpdateRequest._defaults(this);
  }

  GoalsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _targetAmount = $v.targetAmount;
      _deadline = $v.deadline;
      _archived = $v.archived;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsUpdateRequest other) {
    _$v = other as _$GoalsUpdateRequest;
  }

  @override
  void update(void Function(GoalsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsUpdateRequest build() => _build();

  _$GoalsUpdateRequest _build() {
    final _$result = _$v ??
        _$GoalsUpdateRequest._(
          name: name,
          icon: icon,
          color: color,
          targetAmount: targetAmount,
          deadline: deadline,
          archived: archived,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
