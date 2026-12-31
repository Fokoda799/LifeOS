// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_teal =
    const GoalsCreateRequestColorEnum._('teal');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_blue =
    const GoalsCreateRequestColorEnum._('blue');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_indigo =
    const GoalsCreateRequestColorEnum._('indigo');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_purple =
    const GoalsCreateRequestColorEnum._('purple');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_pink =
    const GoalsCreateRequestColorEnum._('pink');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_red =
    const GoalsCreateRequestColorEnum._('red');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_orange =
    const GoalsCreateRequestColorEnum._('orange');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_amber =
    const GoalsCreateRequestColorEnum._('amber');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_green =
    const GoalsCreateRequestColorEnum._('green');
const GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnum_slate =
    const GoalsCreateRequestColorEnum._('slate');

GoalsCreateRequestColorEnum _$goalsCreateRequestColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$goalsCreateRequestColorEnum_teal;
    case 'blue':
      return _$goalsCreateRequestColorEnum_blue;
    case 'indigo':
      return _$goalsCreateRequestColorEnum_indigo;
    case 'purple':
      return _$goalsCreateRequestColorEnum_purple;
    case 'pink':
      return _$goalsCreateRequestColorEnum_pink;
    case 'red':
      return _$goalsCreateRequestColorEnum_red;
    case 'orange':
      return _$goalsCreateRequestColorEnum_orange;
    case 'amber':
      return _$goalsCreateRequestColorEnum_amber;
    case 'green':
      return _$goalsCreateRequestColorEnum_green;
    case 'slate':
      return _$goalsCreateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GoalsCreateRequestColorEnum>
    _$goalsCreateRequestColorEnumValues =
    BuiltSet<GoalsCreateRequestColorEnum>(const <GoalsCreateRequestColorEnum>[
  _$goalsCreateRequestColorEnum_teal,
  _$goalsCreateRequestColorEnum_blue,
  _$goalsCreateRequestColorEnum_indigo,
  _$goalsCreateRequestColorEnum_purple,
  _$goalsCreateRequestColorEnum_pink,
  _$goalsCreateRequestColorEnum_red,
  _$goalsCreateRequestColorEnum_orange,
  _$goalsCreateRequestColorEnum_amber,
  _$goalsCreateRequestColorEnum_green,
  _$goalsCreateRequestColorEnum_slate,
]);

Serializer<GoalsCreateRequestColorEnum>
    _$goalsCreateRequestColorEnumSerializer =
    _$GoalsCreateRequestColorEnumSerializer();

class _$GoalsCreateRequestColorEnumSerializer
    implements PrimitiveSerializer<GoalsCreateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[GoalsCreateRequestColorEnum];
  @override
  final String wireName = 'GoalsCreateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, GoalsCreateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  GoalsCreateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      GoalsCreateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$GoalsCreateRequest extends GoalsCreateRequest {
  @override
  final String name;
  @override
  final String? icon;
  @override
  final GoalsCreateRequestColorEnum? color;
  @override
  final String? currency;
  @override
  final String targetAmount;
  @override
  final Date? deadline;

  factory _$GoalsCreateRequest(
          [void Function(GoalsCreateRequestBuilder)? updates]) =>
      (GoalsCreateRequestBuilder()..update(updates))._build();

  _$GoalsCreateRequest._(
      {required this.name,
      this.icon,
      this.color,
      this.currency,
      required this.targetAmount,
      this.deadline})
      : super._();
  @override
  GoalsCreateRequest rebuild(
          void Function(GoalsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsCreateRequestBuilder toBuilder() =>
      GoalsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsCreateRequest &&
        name == other.name &&
        icon == other.icon &&
        color == other.color &&
        currency == other.currency &&
        targetAmount == other.targetAmount &&
        deadline == other.deadline;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, targetAmount.hashCode);
    _$hash = $jc(_$hash, deadline.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsCreateRequest')
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color)
          ..add('currency', currency)
          ..add('targetAmount', targetAmount)
          ..add('deadline', deadline))
        .toString();
  }
}

class GoalsCreateRequestBuilder
    implements Builder<GoalsCreateRequest, GoalsCreateRequestBuilder> {
  _$GoalsCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  GoalsCreateRequestColorEnum? _color;
  GoalsCreateRequestColorEnum? get color => _$this._color;
  set color(GoalsCreateRequestColorEnum? color) => _$this._color = color;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _targetAmount;
  String? get targetAmount => _$this._targetAmount;
  set targetAmount(String? targetAmount) => _$this._targetAmount = targetAmount;

  Date? _deadline;
  Date? get deadline => _$this._deadline;
  set deadline(Date? deadline) => _$this._deadline = deadline;

  GoalsCreateRequestBuilder() {
    GoalsCreateRequest._defaults(this);
  }

  GoalsCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _currency = $v.currency;
      _targetAmount = $v.targetAmount;
      _deadline = $v.deadline;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsCreateRequest other) {
    _$v = other as _$GoalsCreateRequest;
  }

  @override
  void update(void Function(GoalsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsCreateRequest build() => _build();

  _$GoalsCreateRequest _build() {
    final _$result = _$v ??
        _$GoalsCreateRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'GoalsCreateRequest', 'name'),
          icon: icon,
          color: color,
          currency: currency,
          targetAmount: BuiltValueNullFieldError.checkNotNull(
              targetAmount, r'GoalsCreateRequest', 'targetAmount'),
          deadline: deadline,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
