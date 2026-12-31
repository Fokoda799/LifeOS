// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labels_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_teal =
    const LabelsCreateRequestColorEnum._('teal');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_blue =
    const LabelsCreateRequestColorEnum._('blue');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_indigo =
    const LabelsCreateRequestColorEnum._('indigo');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_purple =
    const LabelsCreateRequestColorEnum._('purple');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_pink =
    const LabelsCreateRequestColorEnum._('pink');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_red =
    const LabelsCreateRequestColorEnum._('red');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_orange =
    const LabelsCreateRequestColorEnum._('orange');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_amber =
    const LabelsCreateRequestColorEnum._('amber');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_green =
    const LabelsCreateRequestColorEnum._('green');
const LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnum_slate =
    const LabelsCreateRequestColorEnum._('slate');

LabelsCreateRequestColorEnum _$labelsCreateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$labelsCreateRequestColorEnum_teal;
    case 'blue':
      return _$labelsCreateRequestColorEnum_blue;
    case 'indigo':
      return _$labelsCreateRequestColorEnum_indigo;
    case 'purple':
      return _$labelsCreateRequestColorEnum_purple;
    case 'pink':
      return _$labelsCreateRequestColorEnum_pink;
    case 'red':
      return _$labelsCreateRequestColorEnum_red;
    case 'orange':
      return _$labelsCreateRequestColorEnum_orange;
    case 'amber':
      return _$labelsCreateRequestColorEnum_amber;
    case 'green':
      return _$labelsCreateRequestColorEnum_green;
    case 'slate':
      return _$labelsCreateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LabelsCreateRequestColorEnum>
    _$labelsCreateRequestColorEnumValues =
    BuiltSet<LabelsCreateRequestColorEnum>(const <LabelsCreateRequestColorEnum>[
  _$labelsCreateRequestColorEnum_teal,
  _$labelsCreateRequestColorEnum_blue,
  _$labelsCreateRequestColorEnum_indigo,
  _$labelsCreateRequestColorEnum_purple,
  _$labelsCreateRequestColorEnum_pink,
  _$labelsCreateRequestColorEnum_red,
  _$labelsCreateRequestColorEnum_orange,
  _$labelsCreateRequestColorEnum_amber,
  _$labelsCreateRequestColorEnum_green,
  _$labelsCreateRequestColorEnum_slate,
]);

Serializer<LabelsCreateRequestColorEnum>
    _$labelsCreateRequestColorEnumSerializer =
    _$LabelsCreateRequestColorEnumSerializer();

class _$LabelsCreateRequestColorEnumSerializer
    implements PrimitiveSerializer<LabelsCreateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[LabelsCreateRequestColorEnum];
  @override
  final String wireName = 'LabelsCreateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, LabelsCreateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LabelsCreateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LabelsCreateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$LabelsCreateRequest extends LabelsCreateRequest {
  @override
  final String name;
  @override
  final LabelsCreateRequestColorEnum? color;

  factory _$LabelsCreateRequest(
          [void Function(LabelsCreateRequestBuilder)? updates]) =>
      (LabelsCreateRequestBuilder()..update(updates))._build();

  _$LabelsCreateRequest._({required this.name, this.color}) : super._();
  @override
  LabelsCreateRequest rebuild(
          void Function(LabelsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LabelsCreateRequestBuilder toBuilder() =>
      LabelsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LabelsCreateRequest &&
        name == other.name &&
        color == other.color;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LabelsCreateRequest')
          ..add('name', name)
          ..add('color', color))
        .toString();
  }
}

class LabelsCreateRequestBuilder
    implements Builder<LabelsCreateRequest, LabelsCreateRequestBuilder> {
  _$LabelsCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LabelsCreateRequestColorEnum? _color;
  LabelsCreateRequestColorEnum? get color => _$this._color;
  set color(LabelsCreateRequestColorEnum? color) => _$this._color = color;

  LabelsCreateRequestBuilder() {
    LabelsCreateRequest._defaults(this);
  }

  LabelsCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _color = $v.color;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LabelsCreateRequest other) {
    _$v = other as _$LabelsCreateRequest;
  }

  @override
  void update(void Function(LabelsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LabelsCreateRequest build() => _build();

  _$LabelsCreateRequest _build() {
    final _$result = _$v ??
        _$LabelsCreateRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'LabelsCreateRequest', 'name'),
          color: color,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
