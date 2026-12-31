//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/templates_create_request_items_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'templates_create_request.g.dart';

/// TemplatesCreateRequest
///
/// Properties:
/// * [name] 
/// * [notes] 
/// * [items] 
@BuiltValue()
abstract class TemplatesCreateRequest implements Built<TemplatesCreateRequest, TemplatesCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'items')
  BuiltList<TemplatesCreateRequestItemsInner> get items;

  TemplatesCreateRequest._();

  factory TemplatesCreateRequest([void updates(TemplatesCreateRequestBuilder b)]) = _$TemplatesCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TemplatesCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TemplatesCreateRequest> get serializer => _$TemplatesCreateRequestSerializer();
}

class _$TemplatesCreateRequestSerializer implements PrimitiveSerializer<TemplatesCreateRequest> {
  @override
  final Iterable<Type> types = const [TemplatesCreateRequest, _$TemplatesCreateRequest];

  @override
  final String wireName = r'TemplatesCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TemplatesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(String),
      );
    }
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(TemplatesCreateRequestItemsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TemplatesCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TemplatesCreateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.notes = valueDes;
          break;
        case r'items':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(TemplatesCreateRequestItemsInner)]),
          ) as BuiltList<TemplatesCreateRequestItemsInner>;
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
  TemplatesCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TemplatesCreateRequestBuilder();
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

