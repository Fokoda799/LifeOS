//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/exercises_add_from_catalog_request_items_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'exercises_add_from_catalog_request.g.dart';

/// ExercisesAddFromCatalogRequest
///
/// Properties:
/// * [items] 
@BuiltValue()
abstract class ExercisesAddFromCatalogRequest implements Built<ExercisesAddFromCatalogRequest, ExercisesAddFromCatalogRequestBuilder> {
  @BuiltValueField(wireName: r'items')
  BuiltList<ExercisesAddFromCatalogRequestItemsInner> get items;

  ExercisesAddFromCatalogRequest._();

  factory ExercisesAddFromCatalogRequest([void updates(ExercisesAddFromCatalogRequestBuilder b)]) = _$ExercisesAddFromCatalogRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ExercisesAddFromCatalogRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ExercisesAddFromCatalogRequest> get serializer => _$ExercisesAddFromCatalogRequestSerializer();
}

class _$ExercisesAddFromCatalogRequestSerializer implements PrimitiveSerializer<ExercisesAddFromCatalogRequest> {
  @override
  final Iterable<Type> types = const [ExercisesAddFromCatalogRequest, _$ExercisesAddFromCatalogRequest];

  @override
  final String wireName = r'ExercisesAddFromCatalogRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ExercisesAddFromCatalogRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(ExercisesAddFromCatalogRequestItemsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ExercisesAddFromCatalogRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ExercisesAddFromCatalogRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ExercisesAddFromCatalogRequestItemsInner)]),
          ) as BuiltList<ExercisesAddFromCatalogRequestItemsInner>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ExercisesAddFromCatalogRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ExercisesAddFromCatalogRequestBuilder();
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

