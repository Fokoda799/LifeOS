//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/goals_list200_response_goals_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_list200_response.g.dart';

/// GoalsList200Response
///
/// Properties:
/// * [goals] 
@BuiltValue()
abstract class GoalsList200Response implements Built<GoalsList200Response, GoalsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'goals')
  BuiltList<GoalsList200ResponseGoalsInner> get goals;

  GoalsList200Response._();

  factory GoalsList200Response([void updates(GoalsList200ResponseBuilder b)]) = _$GoalsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsList200Response> get serializer => _$GoalsList200ResponseSerializer();
}

class _$GoalsList200ResponseSerializer implements PrimitiveSerializer<GoalsList200Response> {
  @override
  final Iterable<Type> types = const [GoalsList200Response, _$GoalsList200Response];

  @override
  final String wireName = r'GoalsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'goals';
    yield serializers.serialize(
      object.goals,
      specifiedType: const FullType(BuiltList, [FullType(GoalsList200ResponseGoalsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GoalsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'goals':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GoalsList200ResponseGoalsInner)]),
          ) as BuiltList<GoalsList200ResponseGoalsInner>;
          result.goals.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GoalsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsList200ResponseBuilder();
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

