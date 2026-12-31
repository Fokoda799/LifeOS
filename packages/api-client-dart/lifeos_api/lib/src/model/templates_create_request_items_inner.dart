//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'templates_create_request_items_inner.g.dart';

/// TemplatesCreateRequestItemsInner
///
/// Properties:
/// * [exerciseId] 
/// * [sets] 
/// * [reps] 
/// * [weightKg] 
/// * [durationSeconds] 
@BuiltValue()
abstract class TemplatesCreateRequestItemsInner implements Built<TemplatesCreateRequestItemsInner, TemplatesCreateRequestItemsInnerBuilder> {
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

  TemplatesCreateRequestItemsInner._();

  factory TemplatesCreateRequestItemsInner([void updates(TemplatesCreateRequestItemsInnerBuilder b)]) = _$TemplatesCreateRequestItemsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TemplatesCreateRequestItemsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TemplatesCreateRequestItemsInner> get serializer => _$TemplatesCreateRequestItemsInnerSerializer();
}

class _$TemplatesCreateRequestItemsInnerSerializer implements PrimitiveSerializer<TemplatesCreateRequestItemsInner> {
  @override
  final Iterable<Type> types = const [TemplatesCreateRequestItemsInner, _$TemplatesCreateRequestItemsInner];

  @override
  final String wireName = r'TemplatesCreateRequestItemsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TemplatesCreateRequestItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.reps != null) {
      yield r'reps';
      yield serializers.serialize(
        object.reps,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.weightKg != null) {
      yield r'weightKg';
      yield serializers.serialize(
        object.weightKg,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.durationSeconds != null) {
      yield r'durationSeconds';
      yield serializers.serialize(
        object.durationSeconds,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TemplatesCreateRequestItemsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TemplatesCreateRequestItemsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  TemplatesCreateRequestItemsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TemplatesCreateRequestItemsInnerBuilder();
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

