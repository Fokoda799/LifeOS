//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_get_goals200_response.g.dart';

/// BodyGetGoals200Response
///
/// Properties:
/// * [workoutsPerWeek] 
/// * [footballPerWeek] 
/// * [targetWeightKg] 
@BuiltValue()
abstract class BodyGetGoals200Response implements Built<BodyGetGoals200Response, BodyGetGoals200ResponseBuilder> {
  @BuiltValueField(wireName: r'workoutsPerWeek')
  int? get workoutsPerWeek;

  @BuiltValueField(wireName: r'footballPerWeek')
  int? get footballPerWeek;

  @BuiltValueField(wireName: r'targetWeightKg')
  num? get targetWeightKg;

  BodyGetGoals200Response._();

  factory BodyGetGoals200Response([void updates(BodyGetGoals200ResponseBuilder b)]) = _$BodyGetGoals200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyGetGoals200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyGetGoals200Response> get serializer => _$BodyGetGoals200ResponseSerializer();
}

class _$BodyGetGoals200ResponseSerializer implements PrimitiveSerializer<BodyGetGoals200Response> {
  @override
  final Iterable<Type> types = const [BodyGetGoals200Response, _$BodyGetGoals200Response];

  @override
  final String wireName = r'BodyGetGoals200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyGetGoals200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'workoutsPerWeek';
    yield object.workoutsPerWeek == null ? null : serializers.serialize(
      object.workoutsPerWeek,
      specifiedType: const FullType.nullable(int),
    );
    yield r'footballPerWeek';
    yield object.footballPerWeek == null ? null : serializers.serialize(
      object.footballPerWeek,
      specifiedType: const FullType.nullable(int),
    );
    yield r'targetWeightKg';
    yield object.targetWeightKg == null ? null : serializers.serialize(
      object.targetWeightKg,
      specifiedType: const FullType.nullable(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyGetGoals200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyGetGoals200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'workoutsPerWeek':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.workoutsPerWeek = valueDes;
          break;
        case r'footballPerWeek':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.footballPerWeek = valueDes;
          break;
        case r'targetWeightKg':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.targetWeightKg = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyGetGoals200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyGetGoals200ResponseBuilder();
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

