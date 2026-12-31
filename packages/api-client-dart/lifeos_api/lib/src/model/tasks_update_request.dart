//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_update_request.g.dart';

/// TasksUpdateRequest
///
/// Properties:
/// * [title] 
/// * [notes] 
/// * [projectId] 
/// * [dueDate] 
/// * [priority] 
/// * [recurrence] 
/// * [labelIds] 
/// * [completed] 
/// * [status] 
@BuiltValue()
abstract class TasksUpdateRequest implements Built<TasksUpdateRequest, TasksUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'title')
  String? get title;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'projectId')
  String? get projectId;

  @BuiltValueField(wireName: r'dueDate')
  Date? get dueDate;

  @BuiltValueField(wireName: r'priority')
  num? get priority;

  @BuiltValueField(wireName: r'recurrence')
  TasksUpdateRequestRecurrenceEnum? get recurrence;
  // enum recurrenceEnum {  daily,  weekdays,  weekly,  monthly,  };

  @BuiltValueField(wireName: r'labelIds')
  BuiltList<String>? get labelIds;

  @BuiltValueField(wireName: r'completed')
  bool? get completed;

  @BuiltValueField(wireName: r'status')
  TasksUpdateRequestStatusEnum? get status;
  // enum statusEnum {  todo,  doing,  done,  };

  TasksUpdateRequest._();

  factory TasksUpdateRequest([void updates(TasksUpdateRequestBuilder b)]) = _$TasksUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksUpdateRequest> get serializer => _$TasksUpdateRequestSerializer();
}

class _$TasksUpdateRequestSerializer implements PrimitiveSerializer<TasksUpdateRequest> {
  @override
  final Iterable<Type> types = const [TasksUpdateRequest, _$TasksUpdateRequest];

  @override
  final String wireName = r'TasksUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.title != null) {
      yield r'title';
      yield serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.projectId != null) {
      yield r'projectId';
      yield serializers.serialize(
        object.projectId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.dueDate != null) {
      yield r'dueDate';
      yield serializers.serialize(
        object.dueDate,
        specifiedType: const FullType.nullable(Date),
      );
    }
    if (object.priority != null) {
      yield r'priority';
      yield serializers.serialize(
        object.priority,
        specifiedType: const FullType(num),
      );
    }
    if (object.recurrence != null) {
      yield r'recurrence';
      yield serializers.serialize(
        object.recurrence,
        specifiedType: const FullType.nullable(TasksUpdateRequestRecurrenceEnum),
      );
    }
    if (object.labelIds != null) {
      yield r'labelIds';
      yield serializers.serialize(
        object.labelIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.completed != null) {
      yield r'completed';
      yield serializers.serialize(
        object.completed,
        specifiedType: const FullType(bool),
      );
    }
    if (object.status != null) {
      yield r'status';
      yield serializers.serialize(
        object.status,
        specifiedType: const FullType(TasksUpdateRequestStatusEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'projectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.projectId = valueDes;
          break;
        case r'dueDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(Date),
          ) as Date?;
          if (valueDes == null) continue;
          result.dueDate = valueDes;
          break;
        case r'priority':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.priority = valueDes;
          break;
        case r'recurrence':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(TasksUpdateRequestRecurrenceEnum),
          ) as TasksUpdateRequestRecurrenceEnum?;
          if (valueDes == null) continue;
          result.recurrence = valueDes;
          break;
        case r'labelIds':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.labelIds.replace(valueDes);
          break;
        case r'completed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.completed = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(TasksUpdateRequestStatusEnum),
          ) as TasksUpdateRequestStatusEnum;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksUpdateRequestBuilder();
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

class TasksUpdateRequestRecurrenceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'daily')
  static const TasksUpdateRequestRecurrenceEnum daily = _$tasksUpdateRequestRecurrenceEnum_daily;
  @BuiltValueEnumConst(wireName: r'weekdays')
  static const TasksUpdateRequestRecurrenceEnum weekdays = _$tasksUpdateRequestRecurrenceEnum_weekdays;
  @BuiltValueEnumConst(wireName: r'weekly')
  static const TasksUpdateRequestRecurrenceEnum weekly = _$tasksUpdateRequestRecurrenceEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const TasksUpdateRequestRecurrenceEnum monthly = _$tasksUpdateRequestRecurrenceEnum_monthly;

  static Serializer<TasksUpdateRequestRecurrenceEnum> get serializer => _$tasksUpdateRequestRecurrenceEnumSerializer;

  const TasksUpdateRequestRecurrenceEnum._(String name): super(name);

  static BuiltSet<TasksUpdateRequestRecurrenceEnum> get values => _$tasksUpdateRequestRecurrenceEnumValues;
  static TasksUpdateRequestRecurrenceEnum valueOf(String name) => _$tasksUpdateRequestRecurrenceEnumValueOf(name);
}

class TasksUpdateRequestStatusEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'todo')
  static const TasksUpdateRequestStatusEnum todo = _$tasksUpdateRequestStatusEnum_todo;
  @BuiltValueEnumConst(wireName: r'doing')
  static const TasksUpdateRequestStatusEnum doing = _$tasksUpdateRequestStatusEnum_doing;
  @BuiltValueEnumConst(wireName: r'done')
  static const TasksUpdateRequestStatusEnum done = _$tasksUpdateRequestStatusEnum_done;

  static Serializer<TasksUpdateRequestStatusEnum> get serializer => _$tasksUpdateRequestStatusEnumSerializer;

  const TasksUpdateRequestStatusEnum._(String name): super(name);

  static BuiltSet<TasksUpdateRequestStatusEnum> get values => _$tasksUpdateRequestStatusEnumValues;
  static TasksUpdateRequestStatusEnum valueOf(String name) => _$tasksUpdateRequestStatusEnumValueOf(name);
}

