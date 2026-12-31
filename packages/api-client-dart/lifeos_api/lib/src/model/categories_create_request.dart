//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'categories_create_request.g.dart';

/// CategoriesCreateRequest
///
/// Properties:
/// * [kind] 
/// * [name] 
/// * [icon] 
/// * [color] 
@BuiltValue()
abstract class CategoriesCreateRequest implements Built<CategoriesCreateRequest, CategoriesCreateRequestBuilder> {
  @BuiltValueField(wireName: r'kind')
  CategoriesCreateRequestKindEnum get kind;
  // enum kindEnum {  expense,  income,  };

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'icon')
  String get icon;

  @BuiltValueField(wireName: r'color')
  CategoriesCreateRequestColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  CategoriesCreateRequest._();

  factory CategoriesCreateRequest([void updates(CategoriesCreateRequestBuilder b)]) = _$CategoriesCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoriesCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoriesCreateRequest> get serializer => _$CategoriesCreateRequestSerializer();
}

class _$CategoriesCreateRequestSerializer implements PrimitiveSerializer<CategoriesCreateRequest> {
  @override
  final Iterable<Type> types = const [CategoriesCreateRequest, _$CategoriesCreateRequest];

  @override
  final String wireName = r'CategoriesCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoriesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(CategoriesCreateRequestKindEnum),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'icon';
    yield serializers.serialize(
      object.icon,
      specifiedType: const FullType(String),
    );
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(CategoriesCreateRequestColorEnum),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoriesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoriesCreateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(CategoriesCreateRequestKindEnum),
          ) as CategoriesCreateRequestKindEnum;
          result.kind = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(CategoriesCreateRequestColorEnum),
          ) as CategoriesCreateRequestColorEnum;
          result.color = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoriesCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoriesCreateRequestBuilder();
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

class CategoriesCreateRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'expense')
  static const CategoriesCreateRequestKindEnum expense = _$categoriesCreateRequestKindEnum_expense;
  @BuiltValueEnumConst(wireName: r'income')
  static const CategoriesCreateRequestKindEnum income = _$categoriesCreateRequestKindEnum_income;

  static Serializer<CategoriesCreateRequestKindEnum> get serializer => _$categoriesCreateRequestKindEnumSerializer;

  const CategoriesCreateRequestKindEnum._(String name): super(name);

  static BuiltSet<CategoriesCreateRequestKindEnum> get values => _$categoriesCreateRequestKindEnumValues;
  static CategoriesCreateRequestKindEnum valueOf(String name) => _$categoriesCreateRequestKindEnumValueOf(name);
}

class CategoriesCreateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const CategoriesCreateRequestColorEnum teal = _$categoriesCreateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const CategoriesCreateRequestColorEnum blue = _$categoriesCreateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const CategoriesCreateRequestColorEnum indigo = _$categoriesCreateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const CategoriesCreateRequestColorEnum purple = _$categoriesCreateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const CategoriesCreateRequestColorEnum pink = _$categoriesCreateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const CategoriesCreateRequestColorEnum red = _$categoriesCreateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const CategoriesCreateRequestColorEnum orange = _$categoriesCreateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const CategoriesCreateRequestColorEnum amber = _$categoriesCreateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const CategoriesCreateRequestColorEnum green = _$categoriesCreateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const CategoriesCreateRequestColorEnum slate = _$categoriesCreateRequestColorEnum_slate;

  static Serializer<CategoriesCreateRequestColorEnum> get serializer => _$categoriesCreateRequestColorEnumSerializer;

  const CategoriesCreateRequestColorEnum._(String name): super(name);

  static BuiltSet<CategoriesCreateRequestColorEnum> get values => _$categoriesCreateRequestColorEnumValues;
  static CategoriesCreateRequestColorEnum valueOf(String name) => _$categoriesCreateRequestColorEnumValueOf(name);
}

