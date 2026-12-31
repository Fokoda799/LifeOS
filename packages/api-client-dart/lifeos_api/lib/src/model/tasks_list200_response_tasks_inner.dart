//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:lifeos_api/src/model/tasks_list200_response_tasks_inner_subtasks.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_list200_response_tasks_inner.g.dart';

/// TasksList200ResponseTasksInner
///
/// Properties:
/// * [id] 
/// * [projectId] 
/// * [title] 
/// * [notes] 
/// * [dueDate] 
/// * [completedAt] 
/// * [status] 
/// * [recurrence] 
/// * [priority] 
/// * [labelIds] 
/// * [parentId] 
/// * [subtasks] 
/// * [createdAt] 
@BuiltValue()
abstract class TasksList200ResponseTasksInner implements Built<TasksList200ResponseTasksInner, TasksList200ResponseTasksInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'projectId')
  String? get projectId;

  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'dueDate')
  Date? get dueDate;

  @BuiltValueField(wireName: r'completedAt')
  DateTime? get completedAt;

  @BuiltValueField(wireName: r'status')
  TasksList200ResponseTasksInnerStatusEnum get status;
  // enum statusEnum {  todo,  doing,  done,  };

  @BuiltValueField(wireName: r'recurrence')
  TasksList200ResponseTasksInnerRecurrenceEnum? get recurrence;
  // enum recurrenceEnum {  daily,  weekdays,  weekly,  monthly,  };

  @BuiltValueField(wireName: r'priority')
  num get priority;

  @BuiltValueField(wireName: r'labelIds')
  BuiltList<String> get labelIds;

  @BuiltValueField(wireName: r'parentId')
  String? get parentId;

  @BuiltValueField(wireName: r'subtasks')
  TasksList200ResponseTasksInnerSubtasks get subtasks;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  TasksList200ResponseTasksInner._();

  factory TasksList200ResponseTasksInner([void updates(TasksList200ResponseTasksInnerBuilder b)]) = _$TasksList200ResponseTasksInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksList200ResponseTasksInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksList200ResponseTasksInner> get serializer => _$TasksList200ResponseTasksInnerSerializer();
}

class _$TasksList200ResponseTasksInnerSerializer implements PrimitiveSerializer<TasksList200ResponseTasksInner> {
  @override
  final Iterable<Type> types = const [TasksList200ResponseTasksInner, _$TasksList200ResponseTasksInner];

  @override
  final String wireName = r'TasksList200ResponseTasksInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksList200ResponseTasksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'projectId';
    yield object.projectId == null ? null : serializers.serialize(
      object.projectId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    yield r'notes';
    yield object.notes == null ? null : serializers.serialize(
      object.notes,
      specifiedType: const FullType.nullable(String),
    );
    yield r'dueDate';
    yield object.dueDate == null ? null : serializers.serialize(
      object.dueDate,
      specifiedType: const FullType.nullable(Date),
    );
    yield r'completedAt';
    yield object.completedAt == null ? null : serializers.serialize(
      object.completedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(TasksList200ResponseTasksInnerStatusEnum),
    );
    yield r'recurrence';
    yield object.recurrence == null ? null : serializers.serialize(
      object.recurrence,
      specifiedType: const FullType.nullable(TasksList200ResponseTasksInnerRecurrenceEnum),
    );
    yield r'priority';
    yield serializers.serialize(
      object.priority,
      specifiedType: const FullType(num),
    );
    yield r'labelIds';
    yield serializers.serialize(
      object.labelIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'parentId';
    yield object.parentId == null ? null : serializers.serialize(
      object.parentId,
      specifiedType: const FullType.nullable(String),
    );
    yield r'subtasks';
    yield serializers.serialize(
      object.subtasks,
      specifiedType: const FullType(TasksList200ResponseTasksInnerSubtasks),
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
    TasksList200ResponseTasksInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksList200ResponseTasksInnerBuilder result,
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
        case r'projectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.projectId = valueDes;
          break;
        case r'title':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.title = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'dueDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.dueDate = valueDes;
          break;
        case r'completedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.completedAt = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TasksList200ResponseTasksInnerStatusEnum),
          ) as TasksList200ResponseTasksInnerStatusEnum;
          result.status = valueDes;
          break;
        case r'recurrence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TasksList200ResponseTasksInnerRecurrenceEnum),
          ) as TasksList200ResponseTasksInnerRecurrenceEnum?;
          if (valueDes == null) continue;
          result.recurrence = valueDes;
          break;
        case r'priority':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.priority = valueDes;
          break;
        case r'labelIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.labelIds.replace(valueDes);
          break;
        case r'parentId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.parentId = valueDes;
          break;
        case r'subtasks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TasksList200ResponseTasksInnerSubtasks),
          ) as TasksList200ResponseTasksInnerSubtasks;
          result.subtasks.replace(valueDes);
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
  TasksList200ResponseTasksInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksList200ResponseTasksInnerBuilder();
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

class TasksList200ResponseTasksInnerStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'todo')
  static const TasksList200ResponseTasksInnerStatusEnum todo = _$tasksList200ResponseTasksInnerStatusEnum_todo;
  @BuiltValueEnumConst(wireName: r'doing')
  static const TasksList200ResponseTasksInnerStatusEnum doing = _$tasksList200ResponseTasksInnerStatusEnum_doing;
  @BuiltValueEnumConst(wireName: r'done')
  static const TasksList200ResponseTasksInnerStatusEnum done = _$tasksList200ResponseTasksInnerStatusEnum_done;

  static Serializer<TasksList200ResponseTasksInnerStatusEnum> get serializer => _$tasksList200ResponseTasksInnerStatusEnumSerializer;

  const TasksList200ResponseTasksInnerStatusEnum._(String name): super(name);

  static BuiltSet<TasksList200ResponseTasksInnerStatusEnum> get values => _$tasksList200ResponseTasksInnerStatusEnumValues;
  static TasksList200ResponseTasksInnerStatusEnum valueOf(String name) => _$tasksList200ResponseTasksInnerStatusEnumValueOf(name);
}

class TasksList200ResponseTasksInnerRecurrenceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'daily')
  static const TasksList200ResponseTasksInnerRecurrenceEnum daily = _$tasksList200ResponseTasksInnerRecurrenceEnum_daily;
  @BuiltValueEnumConst(wireName: r'weekdays')
  static const TasksList200ResponseTasksInnerRecurrenceEnum weekdays = _$tasksList200ResponseTasksInnerRecurrenceEnum_weekdays;
  @BuiltValueEnumConst(wireName: r'weekly')
  static const TasksList200ResponseTasksInnerRecurrenceEnum weekly = _$tasksList200ResponseTasksInnerRecurrenceEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const TasksList200ResponseTasksInnerRecurrenceEnum monthly = _$tasksList200ResponseTasksInnerRecurrenceEnum_monthly;

  static Serializer<TasksList200ResponseTasksInnerRecurrenceEnum> get serializer => _$tasksList200ResponseTasksInnerRecurrenceEnumSerializer;

  const TasksList200ResponseTasksInnerRecurrenceEnum._(String name): super(name);

  static BuiltSet<TasksList200ResponseTasksInnerRecurrenceEnum> get values => _$tasksList200ResponseTasksInnerRecurrenceEnumValues;
  static TasksList200ResponseTasksInnerRecurrenceEnum valueOf(String name) => _$tasksList200ResponseTasksInnerRecurrenceEnumValueOf(name);
}

