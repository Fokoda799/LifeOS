//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'task_settings_get200_response.g.dart';

/// TaskSettingsGet200Response
///
/// Properties:
/// * [emailReminders] 
@BuiltValue()
abstract class TaskSettingsGet200Response implements Built<TaskSettingsGet200Response, TaskSettingsGet200ResponseBuilder> {
  @BuiltValueField(wireName: r'emailReminders')
  bool get emailReminders;

  TaskSettingsGet200Response._();

  factory TaskSettingsGet200Response([void updates(TaskSettingsGet200ResponseBuilder b)]) = _$TaskSettingsGet200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TaskSettingsGet200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TaskSettingsGet200Response> get serializer => _$TaskSettingsGet200ResponseSerializer();
}

class _$TaskSettingsGet200ResponseSerializer implements PrimitiveSerializer<TaskSettingsGet200Response> {
  @override
  final Iterable<Type> types = const [TaskSettingsGet200Response, _$TaskSettingsGet200Response];

  @override
  final String wireName = r'TaskSettingsGet200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TaskSettingsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'emailReminders';
    yield serializers.serialize(
      object.emailReminders,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TaskSettingsGet200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TaskSettingsGet200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'emailReminders':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.emailReminders = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TaskSettingsGet200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TaskSettingsGet200ResponseBuilder();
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

