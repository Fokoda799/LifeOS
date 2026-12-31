//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/habits_list200_response_habits_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'habits_list200_response.g.dart';

/// HabitsList200Response
///
/// Properties:
/// * [habits] 
@BuiltValue()
abstract class HabitsList200Response implements Built<HabitsList200Response, HabitsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'habits')
  BuiltList<HabitsList200ResponseHabitsInner> get habits;

  HabitsList200Response._();

  factory HabitsList200Response([void updates(HabitsList200ResponseBuilder b)]) = _$HabitsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HabitsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HabitsList200Response> get serializer => _$HabitsList200ResponseSerializer();
}

class _$HabitsList200ResponseSerializer implements PrimitiveSerializer<HabitsList200Response> {
  @override
  final Iterable<Type> types = const [HabitsList200Response, _$HabitsList200Response];

  @override
  final String wireName = r'HabitsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HabitsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'habits';
    yield serializers.serialize(
      object.habits,
      specifiedType: const FullType(BuiltList, [FullType(HabitsList200ResponseHabitsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HabitsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HabitsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'habits':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(HabitsList200ResponseHabitsInner)]),
          ) as BuiltList<HabitsList200ResponseHabitsInner>;
          result.habits.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HabitsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HabitsList200ResponseBuilder();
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

