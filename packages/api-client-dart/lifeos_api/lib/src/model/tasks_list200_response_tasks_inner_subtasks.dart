//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_list200_response_tasks_inner_subtasks.g.dart';

/// TasksList200ResponseTasksInnerSubtasks
///
/// Properties:
/// * [total] 
/// * [done] 
@BuiltValue()
abstract class TasksList200ResponseTasksInnerSubtasks implements Built<TasksList200ResponseTasksInnerSubtasks, TasksList200ResponseTasksInnerSubtasksBuilder> {
  @BuiltValueField(wireName: r'total')
  int get total;

  @BuiltValueField(wireName: r'done')
  int get done;

  TasksList200ResponseTasksInnerSubtasks._();

  factory TasksList200ResponseTasksInnerSubtasks([void updates(TasksList200ResponseTasksInnerSubtasksBuilder b)]) = _$TasksList200ResponseTasksInnerSubtasks;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksList200ResponseTasksInnerSubtasksBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksList200ResponseTasksInnerSubtasks> get serializer => _$TasksList200ResponseTasksInnerSubtasksSerializer();
}

class _$TasksList200ResponseTasksInnerSubtasksSerializer implements PrimitiveSerializer<TasksList200ResponseTasksInnerSubtasks> {
  @override
  final Iterable<Type> types = const [TasksList200ResponseTasksInnerSubtasks, _$TasksList200ResponseTasksInnerSubtasks];

  @override
  final String wireName = r'TasksList200ResponseTasksInnerSubtasks';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksList200ResponseTasksInnerSubtasks object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'total';
    yield serializers.serialize(
      object.total,
      specifiedType: const FullType(int),
    );
    yield r'done';
    yield serializers.serialize(
      object.done,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksList200ResponseTasksInnerSubtasks object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksList200ResponseTasksInnerSubtasksBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'total':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.total = valueDes;
          break;
        case r'done':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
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
  TasksList200ResponseTasksInnerSubtasks deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksList200ResponseTasksInnerSubtasksBuilder();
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

