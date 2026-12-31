//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'templates_list200_response_templates_inner_items_inner.g.dart';

/// TemplatesList200ResponseTemplatesInnerItemsInner
///
/// Properties:
/// * [id] 
/// * [exerciseId] 
/// * [sets] 
/// * [reps] 
/// * [weightKg] 
/// * [durationSeconds] 
@BuiltValue()
abstract class TemplatesList200ResponseTemplatesInnerItemsInner implements Built<TemplatesList200ResponseTemplatesInnerItemsInner, TemplatesList200ResponseTemplatesInnerItemsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'exerciseId')
  String get exerciseId;

  @BuiltValueField(wireName: r'sets')
  int get sets;

  @BuiltValueField(wireName: r'reps')
  int? get reps;

  @BuiltValueField(wireName: r'weightKg')
  num? get weightKg;

  @BuiltValueField(wireName: r'durationSeconds')
  int? get durationSeconds;

  TemplatesList200ResponseTemplatesInnerItemsInner._();

  factory TemplatesList200ResponseTemplatesInnerItemsInner([void updates(TemplatesList200ResponseTemplatesInnerItemsInnerBuilder b)]) = _$TemplatesList200ResponseTemplatesInnerItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TemplatesList200ResponseTemplatesInnerItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TemplatesList200ResponseTemplatesInnerItemsInner> get serializer => _$TemplatesList200ResponseTemplatesInnerItemsInnerSerializer();
}

class _$TemplatesList200ResponseTemplatesInnerItemsInnerSerializer implements PrimitiveSerializer<TemplatesList200ResponseTemplatesInnerItemsInner> {
  @override
  final Iterable<Type> types = const [TemplatesList200ResponseTemplatesInnerItemsInner, _$TemplatesList200ResponseTemplatesInnerItemsInner];

  @override
  final String wireName = r'TemplatesList200ResponseTemplatesInnerItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TemplatesList200ResponseTemplatesInnerItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'exerciseId';
    yield serializers.serialize(
      object.exerciseId,
      specifiedType: const FullType(String),
    );
    yield r'sets';
    yield serializers.serialize(
      object.sets,
      specifiedType: const FullType(int),
    );
    yield r'reps';
    yield object.reps == null ? null : serializers.serialize(
      object.reps,
      specifiedType: const FullType.nullable(int),
    );
    yield r'weightKg';
    yield object.weightKg == null ? null : serializers.serialize(
      object.weightKg,
      specifiedType: const FullType.nullable(num),
    );
    yield r'durationSeconds';
    yield object.durationSeconds == null ? null : serializers.serialize(
      object.durationSeconds,
      specifiedType: const FullType.nullable(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TemplatesList200ResponseTemplatesInnerItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TemplatesList200ResponseTemplatesInnerItemsInnerBuilder result,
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
        case r'exerciseId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.exerciseId = valueDes;
          break;
        case r'sets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.sets = valueDes;
          break;
        case r'reps':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.reps = valueDes;
          break;
        case r'weightKg':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.weightKg = valueDes;
          break;
        case r'durationSeconds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.durationSeconds = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TemplatesList200ResponseTemplatesInnerItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TemplatesList200ResponseTemplatesInnerItemsInnerBuilder();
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

