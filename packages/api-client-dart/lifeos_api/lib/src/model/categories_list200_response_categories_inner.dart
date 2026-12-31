//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'categories_list200_response_categories_inner.g.dart';

/// CategoriesList200ResponseCategoriesInner
///
/// Properties:
/// * [id] 
/// * [kind] 
/// * [systemKey] 
/// * [name] 
/// * [icon] 
/// * [color] 
/// * [archivedAt] 
/// * [createdAt] 
@BuiltValue()
abstract class CategoriesList200ResponseCategoriesInner implements Built<CategoriesList200ResponseCategoriesInner, CategoriesList200ResponseCategoriesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'kind')
  CategoriesList200ResponseCategoriesInnerKindEnum get kind;
  // enum kindEnum {  expense,  income,  };

  @BuiltValueField(wireName: r'systemKey')
  String? get systemKey;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'icon')
  String get icon;

  @BuiltValueField(wireName: r'color')
  CategoriesList200ResponseCategoriesInnerColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'archivedAt')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  CategoriesList200ResponseCategoriesInner._();

  factory CategoriesList200ResponseCategoriesInner([void updates(CategoriesList200ResponseCategoriesInnerBuilder b)]) = _$CategoriesList200ResponseCategoriesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoriesList200ResponseCategoriesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoriesList200ResponseCategoriesInner> get serializer => _$CategoriesList200ResponseCategoriesInnerSerializer();
}

class _$CategoriesList200ResponseCategoriesInnerSerializer implements PrimitiveSerializer<CategoriesList200ResponseCategoriesInner> {
  @override
  final Iterable<Type> types = const [CategoriesList200ResponseCategoriesInner, _$CategoriesList200ResponseCategoriesInner];

  @override
  final String wireName = r'CategoriesList200ResponseCategoriesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoriesList200ResponseCategoriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(CategoriesList200ResponseCategoriesInnerKindEnum),
    );
    yield r'systemKey';
    yield object.systemKey == null ? null : serializers.serialize(
      object.systemKey,
      specifiedType: const FullType.nullable(String),
    );
    yield r'name';
    yield object.name == null ? null : serializers.serialize(
      object.name,
      specifiedType: const FullType.nullable(String),
    );
    yield r'icon';
    yield serializers.serialize(
      object.icon,
      specifiedType: const FullType(String),
    );
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(CategoriesList200ResponseCategoriesInnerColorEnum),
    );
    yield r'archivedAt';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoriesList200ResponseCategoriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoriesList200ResponseCategoriesInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoriesList200ResponseCategoriesInnerKindEnum),
          ) as CategoriesList200ResponseCategoriesInnerKindEnum;
          result.kind = valueDes;
          break;
        case r'systemKey':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.systemKey = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'icon':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.icon = valueDes;
          break;
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoriesList200ResponseCategoriesInnerColorEnum),
          ) as CategoriesList200ResponseCategoriesInnerColorEnum;
          result.color = valueDes;
          break;
        case r'archivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoriesList200ResponseCategoriesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoriesList200ResponseCategoriesInnerBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class CategoriesList200ResponseCategoriesInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'expense')
  static const CategoriesList200ResponseCategoriesInnerKindEnum expense = _$categoriesList200ResponseCategoriesInnerKindEnum_expense;
  @BuiltValueEnumConst(wireName: r'income')
  static const CategoriesList200ResponseCategoriesInnerKindEnum income = _$categoriesList200ResponseCategoriesInnerKindEnum_income;

  static Serializer<CategoriesList200ResponseCategoriesInnerKindEnum> get serializer => _$categoriesList200ResponseCategoriesInnerKindEnumSerializer;

  const CategoriesList200ResponseCategoriesInnerKindEnum._(String name): super(name);

  static BuiltSet<CategoriesList200ResponseCategoriesInnerKindEnum> get values => _$categoriesList200ResponseCategoriesInnerKindEnumValues;
  static CategoriesList200ResponseCategoriesInnerKindEnum valueOf(String name) => _$categoriesList200ResponseCategoriesInnerKindEnumValueOf(name);
}

class CategoriesList200ResponseCategoriesInnerColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const CategoriesList200ResponseCategoriesInnerColorEnum teal = _$categoriesList200ResponseCategoriesInnerColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const CategoriesList200ResponseCategoriesInnerColorEnum blue = _$categoriesList200ResponseCategoriesInnerColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const CategoriesList200ResponseCategoriesInnerColorEnum indigo = _$categoriesList200ResponseCategoriesInnerColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const CategoriesList200ResponseCategoriesInnerColorEnum purple = _$categoriesList200ResponseCategoriesInnerColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const CategoriesList200ResponseCategoriesInnerColorEnum pink = _$categoriesList200ResponseCategoriesInnerColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const CategoriesList200ResponseCategoriesInnerColorEnum red = _$categoriesList200ResponseCategoriesInnerColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const CategoriesList200ResponseCategoriesInnerColorEnum orange = _$categoriesList200ResponseCategoriesInnerColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const CategoriesList200ResponseCategoriesInnerColorEnum amber = _$categoriesList200ResponseCategoriesInnerColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const CategoriesList200ResponseCategoriesInnerColorEnum green = _$categoriesList200ResponseCategoriesInnerColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const CategoriesList200ResponseCategoriesInnerColorEnum slate = _$categoriesList200ResponseCategoriesInnerColorEnum_slate;

  static Serializer<CategoriesList200ResponseCategoriesInnerColorEnum> get serializer => _$categoriesList200ResponseCategoriesInnerColorEnumSerializer;

  const CategoriesList200ResponseCategoriesInnerColorEnum._(String name): super(name);

  static BuiltSet<CategoriesList200ResponseCategoriesInnerColorEnum> get values => _$categoriesList200ResponseCategoriesInnerColorEnumValues;
  static CategoriesList200ResponseCategoriesInnerColorEnum valueOf(String name) => _$categoriesList200ResponseCategoriesInnerColorEnumValueOf(name);
}

