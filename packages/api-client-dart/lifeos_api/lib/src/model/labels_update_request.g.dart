// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labels_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_teal =
    const LabelsUpdateRequestColorEnum._('teal');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_blue =
    const LabelsUpdateRequestColorEnum._('blue');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_indigo =
    const LabelsUpdateRequestColorEnum._('indigo');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_purple =
    const LabelsUpdateRequestColorEnum._('purple');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_pink =
    const LabelsUpdateRequestColorEnum._('pink');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_red =
    const LabelsUpdateRequestColorEnum._('red');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_orange =
    const LabelsUpdateRequestColorEnum._('orange');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_amber =
    const LabelsUpdateRequestColorEnum._('amber');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_green =
    const LabelsUpdateRequestColorEnum._('green');
const LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnum_slate =
    const LabelsUpdateRequestColorEnum._('slate');

LabelsUpdateRequestColorEnum _$labelsUpdateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$labelsUpdateRequestColorEnum_teal;
    case 'blue':
      return _$labelsUpdateRequestColorEnum_blue;
    case 'indigo':
      return _$labelsUpdateRequestColorEnum_indigo;
    case 'purple':
      return _$labelsUpdateRequestColorEnum_purple;
    case 'pink':
      return _$labelsUpdateRequestColorEnum_pink;
    case 'red':
      return _$labelsUpdateRequestColorEnum_red;
    case 'orange':
      return _$labelsUpdateRequestColorEnum_orange;
    case 'amber':
      return _$labelsUpdateRequestColorEnum_amber;
    case 'green':
      return _$labelsUpdateRequestColorEnum_green;
    case 'slate':
      return _$labelsUpdateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LabelsUpdateRequestColorEnum>
    _$labelsUpdateRequestColorEnumValues =
    BuiltSet<LabelsUpdateRequestColorEnum>(const <LabelsUpdateRequestColorEnum>[
  _$labelsUpdateRequestColorEnum_teal,
  _$labelsUpdateRequestColorEnum_blue,
  _$labelsUpdateRequestColorEnum_indigo,
  _$labelsUpdateRequestColorEnum_purple,
  _$labelsUpdateRequestColorEnum_pink,
  _$labelsUpdateRequestColorEnum_red,
  _$labelsUpdateRequestColorEnum_orange,
  _$labelsUpdateRequestColorEnum_amber,
  _$labelsUpdateRequestColorEnum_green,
  _$labelsUpdateRequestColorEnum_slate,
]);

Serializer<LabelsUpdateRequestColorEnum>
    _$labelsUpdateRequestColorEnumSerializer =
    _$LabelsUpdateRequestColorEnumSerializer();

class _$LabelsUpdateRequestColorEnumSerializer
    implements PrimitiveSerializer<LabelsUpdateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[LabelsUpdateRequestColorEnum];
  @override
  final String wireName = 'LabelsUpdateRequestColorEnum';

  @override
  Object serialize(Serializers serializers, LabelsUpdateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LabelsUpdateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LabelsUpdateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$LabelsUpdateRequest extends LabelsUpdateRequest {
  @override
  final String? name;
  @override
  final LabelsUpdateRequestColorEnum? color;

  factory _$LabelsUpdateRequest(
          [void Function(LabelsUpdateRequestBuilder)? updates]) =>
      (LabelsUpdateRequestBuilder()..update(updates))._build();

  _$LabelsUpdateRequest._({this.name, this.color}) : super._();
  @override
  LabelsUpdateRequest rebuild(
          void Function(LabelsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LabelsUpdateRequestBuilder toBuilder() =>
      LabelsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LabelsUpdateRequest &&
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
    return (newBuiltValueToStringHelper(r'LabelsUpdateRequest')
          ..add('name', name)
          ..add('color', color))
        .toString();
  }
}

class LabelsUpdateRequestBuilder
    implements Builder<LabelsUpdateRequest, LabelsUpdateRequestBuilder> {
  _$LabelsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LabelsUpdateRequestColorEnum? _color;
  LabelsUpdateRequestColorEnum? get color => _$this._color;
  set color(LabelsUpdateRequestColorEnum? color) => _$this._color = color;

  LabelsUpdateRequestBuilder() {
    LabelsUpdateRequest._defaults(this);
  }

  LabelsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _color = $v.color;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LabelsUpdateRequest other) {
    _$v = other as _$LabelsUpdateRequest;
  }

  @override
  void update(void Function(LabelsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LabelsUpdateRequest build() => _build();

  _$LabelsUpdateRequest _build() {
    final _$result = _$v ??
        _$LabelsUpdateRequest._(
          name: name,
          color: color,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
