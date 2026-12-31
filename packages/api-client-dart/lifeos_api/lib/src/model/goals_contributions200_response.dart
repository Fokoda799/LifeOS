//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/goals_contributions200_response_contributions_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_contributions200_response.g.dart';

/// GoalsContributions200Response
///
/// Properties:
/// * [contributions] 
@BuiltValue()
abstract class GoalsContributions200Response implements Built<GoalsContributions200Response, GoalsContributions200ResponseBuilder> {
  @BuiltValueField(wireName: r'contributions')
  BuiltList<GoalsContributions200ResponseContributionsInner> get contributions;

  GoalsContributions200Response._();

  factory GoalsContributions200Response([void updates(GoalsContributions200ResponseBuilder b)]) = _$GoalsContributions200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsContributions200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsContributions200Response> get serializer => _$GoalsContributions200ResponseSerializer();
}

class _$GoalsContributions200ResponseSerializer implements PrimitiveSerializer<GoalsContributions200Response> {
  @override
  final Iterable<Type> types = const [GoalsContributions200Response, _$GoalsContributions200Response];

  @override
  final String wireName = r'GoalsContributions200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsContributions200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'contributions';
    yield serializers.serialize(
      object.contributions,
      specifiedType: const FullType(BuiltList, [FullType(GoalsContributions200ResponseContributionsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GoalsContributions200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsContributions200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'contributions':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(GoalsContributions200ResponseContributionsInner)]),
          ) as BuiltList<GoalsContributions200ResponseContributionsInner>;
          result.contributions.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GoalsContributions200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsContributions200ResponseBuilder();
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

