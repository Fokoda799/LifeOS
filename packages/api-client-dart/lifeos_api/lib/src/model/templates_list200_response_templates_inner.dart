//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/templates_list200_response_templates_inner_items_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'templates_list200_response_templates_inner.g.dart';

/// TemplatesList200ResponseTemplatesInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [notes] 
/// * [items] 
/// * [createdAt] 
@BuiltValue()
abstract class TemplatesList200ResponseTemplatesInner implements Built<TemplatesList200ResponseTemplatesInner, TemplatesList200ResponseTemplatesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'items')
  BuiltList<TemplatesList200ResponseTemplatesInnerItemsInner> get items;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  TemplatesList200ResponseTemplatesInner._();

  factory TemplatesList200ResponseTemplatesInner([void updates(TemplatesList200ResponseTemplatesInnerBuilder b)]) = _$TemplatesList200ResponseTemplatesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TemplatesList200ResponseTemplatesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TemplatesList200ResponseTemplatesInner> get serializer => _$TemplatesList200ResponseTemplatesInnerSerializer();
}

class _$TemplatesList200ResponseTemplatesInnerSerializer implements PrimitiveSerializer<TemplatesList200ResponseTemplatesInner> {
  @override
  final Iterable<Type> types = const [TemplatesList200ResponseTemplatesInner, _$TemplatesList200ResponseTemplatesInner];

  @override
  final String wireName = r'TemplatesList200ResponseTemplatesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TemplatesList200ResponseTemplatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'notes';
    yield object.notes == null ? null : serializers.serialize(
      object.notes,
      specifiedType: const FullType.nullable(String),
    );
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(TemplatesList200ResponseTemplatesInnerItemsInner)]),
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
    TemplatesList200ResponseTemplatesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TemplatesList200ResponseTemplatesInnerBuilder result,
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
            specifiedType: const FullType(BuiltList, [FullType(TemplatesList200ResponseTemplatesInnerItemsInner)]),
          ) as BuiltList<TemplatesList200ResponseTemplatesInnerItemsInner>;
          result.items.replace(valueDes);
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
  TemplatesList200ResponseTemplatesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TemplatesList200ResponseTemplatesInnerBuilder();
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

