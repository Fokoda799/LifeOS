// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CategoriesCreateRequestKindEnum
    _$categoriesCreateRequestKindEnum_expense =
    const CategoriesCreateRequestKindEnum._('expense');
const CategoriesCreateRequestKindEnum _$categoriesCreateRequestKindEnum_income =
    const CategoriesCreateRequestKindEnum._('income');

CategoriesCreateRequestKindEnum _$categoriesCreateRequestKindEnumValueOf(
    String name) {
  switch (name) {
    case 'expense':
      return _$categoriesCreateRequestKindEnum_expense;
    case 'income':
      return _$categoriesCreateRequestKindEnum_income;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriesCreateRequestKindEnum>
    _$categoriesCreateRequestKindEnumValues = BuiltSet<
        CategoriesCreateRequestKindEnum>(const <CategoriesCreateRequestKindEnum>[
  _$categoriesCreateRequestKindEnum_expense,
  _$categoriesCreateRequestKindEnum_income,
]);

const CategoriesCreateRequestColorEnum _$categoriesCreateRequestColorEnum_teal =
    const CategoriesCreateRequestColorEnum._('teal');
const CategoriesCreateRequestColorEnum _$categoriesCreateRequestColorEnum_blue =
    const CategoriesCreateRequestColorEnum._('blue');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_indigo =
    const CategoriesCreateRequestColorEnum._('indigo');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_purple =
    const CategoriesCreateRequestColorEnum._('purple');
const CategoriesCreateRequestColorEnum _$categoriesCreateRequestColorEnum_pink =
    const CategoriesCreateRequestColorEnum._('pink');
const CategoriesCreateRequestColorEnum _$categoriesCreateRequestColorEnum_red =
    const CategoriesCreateRequestColorEnum._('red');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_orange =
    const CategoriesCreateRequestColorEnum._('orange');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_amber =
    const CategoriesCreateRequestColorEnum._('amber');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_green =
    const CategoriesCreateRequestColorEnum._('green');
const CategoriesCreateRequestColorEnum
    _$categoriesCreateRequestColorEnum_slate =
    const CategoriesCreateRequestColorEnum._('slate');

CategoriesCreateRequestColorEnum _$categoriesCreateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$categoriesCreateRequestColorEnum_teal;
    case 'blue':
      return _$categoriesCreateRequestColorEnum_blue;
    case 'indigo':
      return _$categoriesCreateRequestColorEnum_indigo;
    case 'purple':
      return _$categoriesCreateRequestColorEnum_purple;
    case 'pink':
      return _$categoriesCreateRequestColorEnum_pink;
    case 'red':
      return _$categoriesCreateRequestColorEnum_red;
    case 'orange':
      return _$categoriesCreateRequestColorEnum_orange;
    case 'amber':
      return _$categoriesCreateRequestColorEnum_amber;
    case 'green':
      return _$categoriesCreateRequestColorEnum_green;
    case 'slate':
      return _$categoriesCreateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriesCreateRequestColorEnum>
    _$categoriesCreateRequestColorEnumValues = BuiltSet<
        CategoriesCreateRequestColorEnum>(const <CategoriesCreateRequestColorEnum>[
  _$categoriesCreateRequestColorEnum_teal,
  _$categoriesCreateRequestColorEnum_blue,
  _$categoriesCreateRequestColorEnum_indigo,
  _$categoriesCreateRequestColorEnum_purple,
  _$categoriesCreateRequestColorEnum_pink,
  _$categoriesCreateRequestColorEnum_red,
  _$categoriesCreateRequestColorEnum_orange,
  _$categoriesCreateRequestColorEnum_amber,
  _$categoriesCreateRequestColorEnum_green,
  _$categoriesCreateRequestColorEnum_slate,
]);

Serializer<CategoriesCreateRequestKindEnum>
    _$categoriesCreateRequestKindEnumSerializer =
    _$CategoriesCreateRequestKindEnumSerializer();
Serializer<CategoriesCreateRequestColorEnum>
    _$categoriesCreateRequestColorEnumSerializer =
    _$CategoriesCreateRequestColorEnumSerializer();

class _$CategoriesCreateRequestKindEnumSerializer
    implements PrimitiveSerializer<CategoriesCreateRequestKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'expense': 'expense',
    'income': 'income',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'expense': 'expense',
    'income': 'income',
  };

  @override
  final Iterable<Type> types = const <Type>[CategoriesCreateRequestKindEnum];
  @override
  final String wireName = 'CategoriesCreateRequestKindEnum';

  @override
  Object serialize(
          Serializers serializers, CategoriesCreateRequestKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CategoriesCreateRequestKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CategoriesCreateRequestKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$CategoriesCreateRequestColorEnumSerializer
    implements PrimitiveSerializer<CategoriesCreateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[CategoriesCreateRequestColorEnum];
  @override
  final String wireName = 'CategoriesCreateRequestColorEnum';

  @override
  Object serialize(
          Serializers serializers, CategoriesCreateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CategoriesCreateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CategoriesCreateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$CategoriesCreateRequest extends CategoriesCreateRequest {
  @override
  final CategoriesCreateRequestKindEnum kind;
  @override
  final String name;
  @override
  final String icon;
  @override
  final CategoriesCreateRequestColorEnum color;

  factory _$CategoriesCreateRequest(
          [void Function(CategoriesCreateRequestBuilder)? updates]) =>
      (CategoriesCreateRequestBuilder()..update(updates))._build();

  _$CategoriesCreateRequest._(
      {required this.kind,
      required this.name,
      required this.icon,
      required this.color})
      : super._();
  @override
  CategoriesCreateRequest rebuild(
          void Function(CategoriesCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoriesCreateRequestBuilder toBuilder() =>
      CategoriesCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoriesCreateRequest &&
        kind == other.kind &&
        name == other.name &&
        icon == other.icon &&
        color == other.color;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoriesCreateRequest')
          ..add('kind', kind)
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color))
        .toString();
  }
}

class CategoriesCreateRequestBuilder
    implements
        Builder<CategoriesCreateRequest, CategoriesCreateRequestBuilder> {
  _$CategoriesCreateRequest? _$v;

  CategoriesCreateRequestKindEnum? _kind;
  CategoriesCreateRequestKindEnum? get kind => _$this._kind;
  set kind(CategoriesCreateRequestKindEnum? kind) => _$this._kind = kind;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  CategoriesCreateRequestColorEnum? _color;
  CategoriesCreateRequestColorEnum? get color => _$this._color;
  set color(CategoriesCreateRequestColorEnum? color) => _$this._color = color;

  CategoriesCreateRequestBuilder() {
    CategoriesCreateRequest._defaults(this);
  }

  CategoriesCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _kind = $v.kind;
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoriesCreateRequest other) {
    _$v = other as _$CategoriesCreateRequest;
  }

  @override
  void update(void Function(CategoriesCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoriesCreateRequest build() => _build();

  _$CategoriesCreateRequest _build() {
    final _$result = _$v ??
        _$CategoriesCreateRequest._(
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'CategoriesCreateRequest', 'kind'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'CategoriesCreateRequest', 'name'),
          icon: BuiltValueNullFieldError.checkNotNull(
              icon, r'CategoriesCreateRequest', 'icon'),
          color: BuiltValueNullFieldError.checkNotNull(
              color, r'CategoriesCreateRequest', 'color'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
