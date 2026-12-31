// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CategoriesUpdateRequestColorEnum _$categoriesUpdateRequestColorEnum_teal =
    const CategoriesUpdateRequestColorEnum._('teal');
const CategoriesUpdateRequestColorEnum _$categoriesUpdateRequestColorEnum_blue =
    const CategoriesUpdateRequestColorEnum._('blue');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_indigo =
    const CategoriesUpdateRequestColorEnum._('indigo');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_purple =
    const CategoriesUpdateRequestColorEnum._('purple');
const CategoriesUpdateRequestColorEnum _$categoriesUpdateRequestColorEnum_pink =
    const CategoriesUpdateRequestColorEnum._('pink');
const CategoriesUpdateRequestColorEnum _$categoriesUpdateRequestColorEnum_red =
    const CategoriesUpdateRequestColorEnum._('red');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_orange =
    const CategoriesUpdateRequestColorEnum._('orange');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_amber =
    const CategoriesUpdateRequestColorEnum._('amber');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_green =
    const CategoriesUpdateRequestColorEnum._('green');
const CategoriesUpdateRequestColorEnum
    _$categoriesUpdateRequestColorEnum_slate =
    const CategoriesUpdateRequestColorEnum._('slate');

CategoriesUpdateRequestColorEnum _$categoriesUpdateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$categoriesUpdateRequestColorEnum_teal;
    case 'blue':
      return _$categoriesUpdateRequestColorEnum_blue;
    case 'indigo':
      return _$categoriesUpdateRequestColorEnum_indigo;
    case 'purple':
      return _$categoriesUpdateRequestColorEnum_purple;
    case 'pink':
      return _$categoriesUpdateRequestColorEnum_pink;
    case 'red':
      return _$categoriesUpdateRequestColorEnum_red;
    case 'orange':
      return _$categoriesUpdateRequestColorEnum_orange;
    case 'amber':
      return _$categoriesUpdateRequestColorEnum_amber;
    case 'green':
      return _$categoriesUpdateRequestColorEnum_green;
    case 'slate':
      return _$categoriesUpdateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriesUpdateRequestColorEnum>
    _$categoriesUpdateRequestColorEnumValues = BuiltSet<
        CategoriesUpdateRequestColorEnum>(const <CategoriesUpdateRequestColorEnum>[
  _$categoriesUpdateRequestColorEnum_teal,
  _$categoriesUpdateRequestColorEnum_blue,
  _$categoriesUpdateRequestColorEnum_indigo,
  _$categoriesUpdateRequestColorEnum_purple,
  _$categoriesUpdateRequestColorEnum_pink,
  _$categoriesUpdateRequestColorEnum_red,
  _$categoriesUpdateRequestColorEnum_orange,
  _$categoriesUpdateRequestColorEnum_amber,
  _$categoriesUpdateRequestColorEnum_green,
  _$categoriesUpdateRequestColorEnum_slate,
]);

Serializer<CategoriesUpdateRequestColorEnum>
    _$categoriesUpdateRequestColorEnumSerializer =
    _$CategoriesUpdateRequestColorEnumSerializer();

class _$CategoriesUpdateRequestColorEnumSerializer
    implements PrimitiveSerializer<CategoriesUpdateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[CategoriesUpdateRequestColorEnum];
  @override
  final String wireName = 'CategoriesUpdateRequestColorEnum';

  @override
  Object serialize(
          Serializers serializers, CategoriesUpdateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CategoriesUpdateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CategoriesUpdateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$CategoriesUpdateRequest extends CategoriesUpdateRequest {
  @override
  final String? name;
  @override
  final String? icon;
  @override
  final CategoriesUpdateRequestColorEnum? color;
  @override
  final bool? archived;

  factory _$CategoriesUpdateRequest(
          [void Function(CategoriesUpdateRequestBuilder)? updates]) =>
      (CategoriesUpdateRequestBuilder()..update(updates))._build();

  _$CategoriesUpdateRequest._({this.name, this.icon, this.color, this.archived})
      : super._();
  @override
  CategoriesUpdateRequest rebuild(
          void Function(CategoriesUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoriesUpdateRequestBuilder toBuilder() =>
      CategoriesUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoriesUpdateRequest &&
        name == other.name &&
        icon == other.icon &&
        color == other.color &&
        archived == other.archived;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, archived.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoriesUpdateRequest')
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color)
          ..add('archived', archived))
        .toString();
  }
}

class CategoriesUpdateRequestBuilder
    implements
        Builder<CategoriesUpdateRequest, CategoriesUpdateRequestBuilder> {
  _$CategoriesUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  CategoriesUpdateRequestColorEnum? _color;
  CategoriesUpdateRequestColorEnum? get color => _$this._color;
  set color(CategoriesUpdateRequestColorEnum? color) => _$this._color = color;

  bool? _archived;
  bool? get archived => _$this._archived;
  set archived(bool? archived) => _$this._archived = archived;

  CategoriesUpdateRequestBuilder() {
    CategoriesUpdateRequest._defaults(this);
  }

  CategoriesUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _archived = $v.archived;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoriesUpdateRequest other) {
    _$v = other as _$CategoriesUpdateRequest;
  }

  @override
  void update(void Function(CategoriesUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoriesUpdateRequest build() => _build();

  _$CategoriesUpdateRequest _build() {
    final _$result = _$v ??
        _$CategoriesUpdateRequest._(
          name: name,
          icon: icon,
          color: color,
          archived: archived,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
