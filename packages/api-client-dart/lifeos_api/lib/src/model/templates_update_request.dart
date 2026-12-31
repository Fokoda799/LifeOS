//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/templates_create_request_items_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'templates_update_request.g.dart';

/// TemplatesUpdateRequest
///
/// Properties:
/// * [name] 
/// * [notes] 
/// * [items] 
@BuiltValue()
abstract class TemplatesUpdateRequest implements Built<TemplatesUpdateRequest, TemplatesUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'items')
  BuiltList<TemplatesCreateRequestItemsInner>? get items;

  TemplatesUpdateRequest._();

  factory TemplatesUpdateRequest([void updates(TemplatesUpdateRequestBuilder b)]) = _$TemplatesUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TemplatesUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TemplatesUpdateRequest> get serializer => _$TemplatesUpdateRequestSerializer();
}

class _$TemplatesUpdateRequestSerializer implements PrimitiveSerializer<TemplatesUpdateRequest> {
  @override
  final Iterable<Type> types = const [TemplatesUpdateRequest, _$TemplatesUpdateRequest];

  @override
  final String wireName = r'TemplatesUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TemplatesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.items != null) {
      yield r'items';
      yield serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, [FullType(TemplatesCreateRequestItemsInner)]),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TemplatesUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TemplatesUpdateRequestBuilder result,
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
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
  TemplatesUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TemplatesUpdateRequestBuilder();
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

