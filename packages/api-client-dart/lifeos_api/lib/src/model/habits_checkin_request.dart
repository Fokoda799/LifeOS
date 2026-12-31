//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'habits_checkin_request.g.dart';

/// HabitsCheckinRequest
///
/// Properties:
/// * [day] 
/// * [done] 
@BuiltValue()
abstract class HabitsCheckinRequest implements Built<HabitsCheckinRequest, HabitsCheckinRequestBuilder> {
  @BuiltValueField(wireName: r'day')
  Date get day;

  @BuiltValueField(wireName: r'done')
  bool get done;

  HabitsCheckinRequest._();

  factory HabitsCheckinRequest([void updates(HabitsCheckinRequestBuilder b)]) = _$HabitsCheckinRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(HabitsCheckinRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<HabitsCheckinRequest> get serializer => _$HabitsCheckinRequestSerializer();
}

class _$HabitsCheckinRequestSerializer implements PrimitiveSerializer<HabitsCheckinRequest> {
  @override
  final Iterable<Type> types = const [HabitsCheckinRequest, _$HabitsCheckinRequest];

  @override
  final String wireName = r'HabitsCheckinRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    HabitsCheckinRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'day';
    yield serializers.serialize(
      object.day,
      specifiedType: const FullType(Date),
    );
    yield r'done';
    yield serializers.serialize(
      object.done,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    HabitsCheckinRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required HabitsCheckinRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'day':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.day = valueDes;
          break;
        case r'done':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.done = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  HabitsCheckinRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = HabitsCheckinRequestBuilder();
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

