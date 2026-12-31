//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/categories_list200_response_categories_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'categories_list200_response.g.dart';

/// CategoriesList200Response
///
/// Properties:
/// * [categories] 
@BuiltValue()
abstract class CategoriesList200Response implements Built<CategoriesList200Response, CategoriesList200ResponseBuilder> {
  @BuiltValueField(wireName: r'categories')
  BuiltList<CategoriesList200ResponseCategoriesInner> get categories;

  CategoriesList200Response._();

  factory CategoriesList200Response([void updates(CategoriesList200ResponseBuilder b)]) = _$CategoriesList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CategoriesList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CategoriesList200Response> get serializer => _$CategoriesList200ResponseSerializer();
}

class _$CategoriesList200ResponseSerializer implements PrimitiveSerializer<CategoriesList200Response> {
  @override
  final Iterable<Type> types = const [CategoriesList200Response, _$CategoriesList200Response];

  @override
  final String wireName = r'CategoriesList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CategoriesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'categories';
    yield serializers.serialize(
      object.categories,
      specifiedType: const FullType(BuiltList, [FullType(CategoriesList200ResponseCategoriesInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CategoriesList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CategoriesList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'categories':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CategoriesList200ResponseCategoriesInner)]),
          ) as BuiltList<CategoriesList200ResponseCategoriesInner>;
          result.categories.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CategoriesList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CategoriesList200ResponseBuilder();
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

