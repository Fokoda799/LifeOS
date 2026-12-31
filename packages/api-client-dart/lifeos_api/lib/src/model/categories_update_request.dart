//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'categories_update_request.g.dart';

/// CategoriesUpdateRequest
///
/// Properties:
/// * [name] 
/// * [icon] 
/// * [color] 
/// * [archived] 
@BuiltValue()
abstract class CategoriesUpdateRequest implements Built<CategoriesUpdateRequest, CategoriesUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'icon')
  String? get icon;

  @BuiltValueField(wireName: r'color')
  CategoriesUpdateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'archived')
  bool? get archived;

  CategoriesUpdateRequest._();

  factory CategoriesUpdateRequest([void updates(CategoriesUpdateRequestBuilder b)]) = _$CategoriesUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoriesUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoriesUpdateRequest> get serializer => _$CategoriesUpdateRequestSerializer();
}

class _$CategoriesUpdateRequestSerializer implements PrimitiveSerializer<CategoriesUpdateRequest> {
  @override
  final Iterable<Type> types = const [CategoriesUpdateRequest, _$CategoriesUpdateRequest];

  @override
  final String wireName = r'CategoriesUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoriesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.icon != null) {
      yield r'icon';
      yield serializers.serialize(
        object.icon,
        specifiedType: const FullType(String),
      );
    }
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(CategoriesUpdateRequestColorEnum),
      );
    }
    if (object.archived != null) {
      yield r'archived';
      yield serializers.serialize(
        object.archived,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoriesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoriesUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(CategoriesUpdateRequestColorEnum),
          ) as CategoriesUpdateRequestColorEnum;
          result.color = valueDes;
          break;
        case r'archived':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.archived = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoriesUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoriesUpdateRequestBuilder();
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

class CategoriesUpdateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const CategoriesUpdateRequestColorEnum teal = _$categoriesUpdateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const CategoriesUpdateRequestColorEnum blue = _$categoriesUpdateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const CategoriesUpdateRequestColorEnum indigo = _$categoriesUpdateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const CategoriesUpdateRequestColorEnum purple = _$categoriesUpdateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const CategoriesUpdateRequestColorEnum pink = _$categoriesUpdateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const CategoriesUpdateRequestColorEnum red = _$categoriesUpdateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const CategoriesUpdateRequestColorEnum orange = _$categoriesUpdateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const CategoriesUpdateRequestColorEnum amber = _$categoriesUpdateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const CategoriesUpdateRequestColorEnum green = _$categoriesUpdateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const CategoriesUpdateRequestColorEnum slate = _$categoriesUpdateRequestColorEnum_slate;

  static Serializer<CategoriesUpdateRequestColorEnum> get serializer => _$categoriesUpdateRequestColorEnumSerializer;

  const CategoriesUpdateRequestColorEnum._(String name): super(name);

  static BuiltSet<CategoriesUpdateRequestColorEnum> get values => _$categoriesUpdateRequestColorEnumValues;
  static CategoriesUpdateRequestColorEnum valueOf(String name) => _$categoriesUpdateRequestColorEnumValueOf(name);
}

