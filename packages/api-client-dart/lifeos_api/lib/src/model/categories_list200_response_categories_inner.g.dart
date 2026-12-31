// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_list200_response_categories_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const CategoriesList200ResponseCategoriesInnerKindEnum
    _$categoriesList200ResponseCategoriesInnerKindEnum_expense =
    const CategoriesList200ResponseCategoriesInnerKindEnum._('expense');
const CategoriesList200ResponseCategoriesInnerKindEnum
    _$categoriesList200ResponseCategoriesInnerKindEnum_income =
    const CategoriesList200ResponseCategoriesInnerKindEnum._('income');

CategoriesList200ResponseCategoriesInnerKindEnum
    _$categoriesList200ResponseCategoriesInnerKindEnumValueOf(String name) {
  switch (name) {
    case 'expense':
      return _$categoriesList200ResponseCategoriesInnerKindEnum_expense;
    case 'income':
      return _$categoriesList200ResponseCategoriesInnerKindEnum_income;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriesList200ResponseCategoriesInnerKindEnum>
    _$categoriesList200ResponseCategoriesInnerKindEnumValues = BuiltSet<
        CategoriesList200ResponseCategoriesInnerKindEnum>(const <CategoriesList200ResponseCategoriesInnerKindEnum>[
  _$categoriesList200ResponseCategoriesInnerKindEnum_expense,
  _$categoriesList200ResponseCategoriesInnerKindEnum_income,
]);

const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_teal =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('teal');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_blue =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('blue');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_indigo =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('indigo');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_purple =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('purple');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_pink =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('pink');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_red =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('red');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_orange =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('orange');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_amber =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('amber');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_green =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('green');
const CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnum_slate =
    const CategoriesList200ResponseCategoriesInnerColorEnum._('slate');

CategoriesList200ResponseCategoriesInnerColorEnum
    _$categoriesList200ResponseCategoriesInnerColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_teal;
    case 'blue':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_blue;
    case 'indigo':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_indigo;
    case 'purple':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_purple;
    case 'pink':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_pink;
    case 'red':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_red;
    case 'orange':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_orange;
    case 'amber':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_amber;
    case 'green':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_green;
    case 'slate':
      return _$categoriesList200ResponseCategoriesInnerColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<CategoriesList200ResponseCategoriesInnerColorEnum>
    _$categoriesList200ResponseCategoriesInnerColorEnumValues = BuiltSet<
        CategoriesList200ResponseCategoriesInnerColorEnum>(const <CategoriesList200ResponseCategoriesInnerColorEnum>[
  _$categoriesList200ResponseCategoriesInnerColorEnum_teal,
  _$categoriesList200ResponseCategoriesInnerColorEnum_blue,
  _$categoriesList200ResponseCategoriesInnerColorEnum_indigo,
  _$categoriesList200ResponseCategoriesInnerColorEnum_purple,
  _$categoriesList200ResponseCategoriesInnerColorEnum_pink,
  _$categoriesList200ResponseCategoriesInnerColorEnum_red,
  _$categoriesList200ResponseCategoriesInnerColorEnum_orange,
  _$categoriesList200ResponseCategoriesInnerColorEnum_amber,
  _$categoriesList200ResponseCategoriesInnerColorEnum_green,
  _$categoriesList200ResponseCategoriesInnerColorEnum_slate,
]);

Serializer<CategoriesList200ResponseCategoriesInnerKindEnum>
    _$categoriesList200ResponseCategoriesInnerKindEnumSerializer =
    _$CategoriesList200ResponseCategoriesInnerKindEnumSerializer();
Serializer<CategoriesList200ResponseCategoriesInnerColorEnum>
    _$categoriesList200ResponseCategoriesInnerColorEnumSerializer =
    _$CategoriesList200ResponseCategoriesInnerColorEnumSerializer();

class _$CategoriesList200ResponseCategoriesInnerKindEnumSerializer
    implements
        PrimitiveSerializer<CategoriesList200ResponseCategoriesInnerKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'expense': 'expense',
    'income': 'income',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'expense': 'expense',
    'income': 'income',
  };

  @override
  final Iterable<Type> types = const <Type>[
    CategoriesList200ResponseCategoriesInnerKindEnum
  ];
  @override
  final String wireName = 'CategoriesList200ResponseCategoriesInnerKindEnum';

  @override
  Object serialize(Serializers serializers,
          CategoriesList200ResponseCategoriesInnerKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CategoriesList200ResponseCategoriesInnerKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CategoriesList200ResponseCategoriesInnerKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$CategoriesList200ResponseCategoriesInnerColorEnumSerializer
    implements
        PrimitiveSerializer<CategoriesList200ResponseCategoriesInnerColorEnum> {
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
    CategoriesList200ResponseCategoriesInnerColorEnum
  ];
  @override
  final String wireName = 'CategoriesList200ResponseCategoriesInnerColorEnum';

  @override
  Object serialize(Serializers serializers,
          CategoriesList200ResponseCategoriesInnerColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  CategoriesList200ResponseCategoriesInnerColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      CategoriesList200ResponseCategoriesInnerColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$CategoriesList200ResponseCategoriesInner
    extends CategoriesList200ResponseCategoriesInner {
  @override
  final String id;
  @override
  final CategoriesList200ResponseCategoriesInnerKindEnum kind;
  @override
  final String? systemKey;
  @override
  final String? name;
  @override
  final String icon;
  @override
  final CategoriesList200ResponseCategoriesInnerColorEnum color;
  @override
  final DateTime? archivedAt;
  @override
  final DateTime createdAt;

  factory _$CategoriesList200ResponseCategoriesInner(
          [void Function(CategoriesList200ResponseCategoriesInnerBuilder)?
              updates]) =>
      (CategoriesList200ResponseCategoriesInnerBuilder()..update(updates))
          ._build();

  _$CategoriesList200ResponseCategoriesInner._(
      {required this.id,
      required this.kind,
      this.systemKey,
      this.name,
      required this.icon,
      required this.color,
      this.archivedAt,
      required this.createdAt})
      : super._();
  @override
  CategoriesList200ResponseCategoriesInner rebuild(
          void Function(CategoriesList200ResponseCategoriesInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoriesList200ResponseCategoriesInnerBuilder toBuilder() =>
      CategoriesList200ResponseCategoriesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoriesList200ResponseCategoriesInner &&
        id == other.id &&
        kind == other.kind &&
        systemKey == other.systemKey &&
        name == other.name &&
        icon == other.icon &&
        color == other.color &&
        archivedAt == other.archivedAt &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, systemKey.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, icon.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'CategoriesList200ResponseCategoriesInner')
          ..add('id', id)
          ..add('kind', kind)
          ..add('systemKey', systemKey)
          ..add('name', name)
          ..add('icon', icon)
          ..add('color', color)
          ..add('archivedAt', archivedAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class CategoriesList200ResponseCategoriesInnerBuilder
    implements
        Builder<CategoriesList200ResponseCategoriesInner,
            CategoriesList200ResponseCategoriesInnerBuilder> {
  _$CategoriesList200ResponseCategoriesInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  CategoriesList200ResponseCategoriesInnerKindEnum? _kind;
  CategoriesList200ResponseCategoriesInnerKindEnum? get kind => _$this._kind;
  set kind(CategoriesList200ResponseCategoriesInnerKindEnum? kind) =>
      _$this._kind = kind;

  String? _systemKey;
  String? get systemKey => _$this._systemKey;
  set systemKey(String? systemKey) => _$this._systemKey = systemKey;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _icon;
  String? get icon => _$this._icon;
  set icon(String? icon) => _$this._icon = icon;

  CategoriesList200ResponseCategoriesInnerColorEnum? _color;
  CategoriesList200ResponseCategoriesInnerColorEnum? get color => _$this._color;
  set color(CategoriesList200ResponseCategoriesInnerColorEnum? color) =>
      _$this._color = color;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  CategoriesList200ResponseCategoriesInnerBuilder() {
    CategoriesList200ResponseCategoriesInner._defaults(this);
  }

  CategoriesList200ResponseCategoriesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _kind = $v.kind;
      _systemKey = $v.systemKey;
      _name = $v.name;
      _icon = $v.icon;
      _color = $v.color;
      _archivedAt = $v.archivedAt;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoriesList200ResponseCategoriesInner other) {
    _$v = other as _$CategoriesList200ResponseCategoriesInner;
  }

  @override
  void update(
      void Function(CategoriesList200ResponseCategoriesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoriesList200ResponseCategoriesInner build() => _build();

  _$CategoriesList200ResponseCategoriesInner _build() {
    final _$result = _$v ??
        _$CategoriesList200ResponseCategoriesInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'CategoriesList200ResponseCategoriesInner', 'id'),
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'CategoriesList200ResponseCategoriesInner', 'kind'),
          systemKey: systemKey,
          name: name,
          icon: BuiltValueNullFieldError.checkNotNull(
              icon, r'CategoriesList200ResponseCategoriesInner', 'icon'),
          color: BuiltValueNullFieldError.checkNotNull(
              color, r'CategoriesList200ResponseCategoriesInner', 'color'),
          archivedAt: archivedAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(createdAt,
              r'CategoriesList200ResponseCategoriesInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
