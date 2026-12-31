// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labels_list200_response_labels_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_teal =
    const LabelsList200ResponseLabelsInnerColorEnum._('teal');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_blue =
    const LabelsList200ResponseLabelsInnerColorEnum._('blue');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_indigo =
    const LabelsList200ResponseLabelsInnerColorEnum._('indigo');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_purple =
    const LabelsList200ResponseLabelsInnerColorEnum._('purple');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_pink =
    const LabelsList200ResponseLabelsInnerColorEnum._('pink');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_red =
    const LabelsList200ResponseLabelsInnerColorEnum._('red');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_orange =
    const LabelsList200ResponseLabelsInnerColorEnum._('orange');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_amber =
    const LabelsList200ResponseLabelsInnerColorEnum._('amber');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_green =
    const LabelsList200ResponseLabelsInnerColorEnum._('green');
const LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnum_slate =
    const LabelsList200ResponseLabelsInnerColorEnum._('slate');

LabelsList200ResponseLabelsInnerColorEnum
    _$labelsList200ResponseLabelsInnerColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$labelsList200ResponseLabelsInnerColorEnum_teal;
    case 'blue':
      return _$labelsList200ResponseLabelsInnerColorEnum_blue;
    case 'indigo':
      return _$labelsList200ResponseLabelsInnerColorEnum_indigo;
    case 'purple':
      return _$labelsList200ResponseLabelsInnerColorEnum_purple;
    case 'pink':
      return _$labelsList200ResponseLabelsInnerColorEnum_pink;
    case 'red':
      return _$labelsList200ResponseLabelsInnerColorEnum_red;
    case 'orange':
      return _$labelsList200ResponseLabelsInnerColorEnum_orange;
    case 'amber':
      return _$labelsList200ResponseLabelsInnerColorEnum_amber;
    case 'green':
      return _$labelsList200ResponseLabelsInnerColorEnum_green;
    case 'slate':
      return _$labelsList200ResponseLabelsInnerColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<LabelsList200ResponseLabelsInnerColorEnum>
    _$labelsList200ResponseLabelsInnerColorEnumValues = BuiltSet<
        LabelsList200ResponseLabelsInnerColorEnum>(const <LabelsList200ResponseLabelsInnerColorEnum>[
  _$labelsList200ResponseLabelsInnerColorEnum_teal,
  _$labelsList200ResponseLabelsInnerColorEnum_blue,
  _$labelsList200ResponseLabelsInnerColorEnum_indigo,
  _$labelsList200ResponseLabelsInnerColorEnum_purple,
  _$labelsList200ResponseLabelsInnerColorEnum_pink,
  _$labelsList200ResponseLabelsInnerColorEnum_red,
  _$labelsList200ResponseLabelsInnerColorEnum_orange,
  _$labelsList200ResponseLabelsInnerColorEnum_amber,
  _$labelsList200ResponseLabelsInnerColorEnum_green,
  _$labelsList200ResponseLabelsInnerColorEnum_slate,
]);

Serializer<LabelsList200ResponseLabelsInnerColorEnum>
    _$labelsList200ResponseLabelsInnerColorEnumSerializer =
    _$LabelsList200ResponseLabelsInnerColorEnumSerializer();

class _$LabelsList200ResponseLabelsInnerColorEnumSerializer
    implements PrimitiveSerializer<LabelsList200ResponseLabelsInnerColorEnum> {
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
    LabelsList200ResponseLabelsInnerColorEnum
  ];
  @override
  final String wireName = 'LabelsList200ResponseLabelsInnerColorEnum';

  @override
  Object serialize(Serializers serializers,
          LabelsList200ResponseLabelsInnerColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  LabelsList200ResponseLabelsInnerColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      LabelsList200ResponseLabelsInnerColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$LabelsList200ResponseLabelsInner
    extends LabelsList200ResponseLabelsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final LabelsList200ResponseLabelsInnerColorEnum color;
  @override
  final DateTime createdAt;

  factory _$LabelsList200ResponseLabelsInner(
          [void Function(LabelsList200ResponseLabelsInnerBuilder)? updates]) =>
      (LabelsList200ResponseLabelsInnerBuilder()..update(updates))._build();

  _$LabelsList200ResponseLabelsInner._(
      {required this.id,
      required this.name,
      required this.color,
      required this.createdAt})
      : super._();
  @override
  LabelsList200ResponseLabelsInner rebuild(
          void Function(LabelsList200ResponseLabelsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LabelsList200ResponseLabelsInnerBuilder toBuilder() =>
      LabelsList200ResponseLabelsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LabelsList200ResponseLabelsInner &&
        id == other.id &&
        name == other.name &&
        color == other.color &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LabelsList200ResponseLabelsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('color', color)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class LabelsList200ResponseLabelsInnerBuilder
    implements
        Builder<LabelsList200ResponseLabelsInner,
            LabelsList200ResponseLabelsInnerBuilder> {
  _$LabelsList200ResponseLabelsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  LabelsList200ResponseLabelsInnerColorEnum? _color;
  LabelsList200ResponseLabelsInnerColorEnum? get color => _$this._color;
  set color(LabelsList200ResponseLabelsInnerColorEnum? color) =>
      _$this._color = color;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  LabelsList200ResponseLabelsInnerBuilder() {
    LabelsList200ResponseLabelsInner._defaults(this);
  }

  LabelsList200ResponseLabelsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _color = $v.color;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LabelsList200ResponseLabelsInner other) {
    _$v = other as _$LabelsList200ResponseLabelsInner;
  }

  @override
  void update(void Function(LabelsList200ResponseLabelsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LabelsList200ResponseLabelsInner build() => _build();

  _$LabelsList200ResponseLabelsInner _build() {
    final _$result = _$v ??
        _$LabelsList200ResponseLabelsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'LabelsList200ResponseLabelsInner', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'LabelsList200ResponseLabelsInner', 'name'),
          color: BuiltValueNullFieldError.checkNotNull(
              color, r'LabelsList200ResponseLabelsInner', 'color'),
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'LabelsList200ResponseLabelsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
