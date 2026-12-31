//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tasks_create_request.g.dart';

/// TasksCreateRequest
///
/// Properties:
/// * [title] 
/// * [notes] 
/// * [projectId] 
/// * [dueDate] 
/// * [priority] 
/// * [recurrence] 
/// * [labelIds] 
/// * [parentId] 
@BuiltValue()
abstract class TasksCreateRequest implements Built<TasksCreateRequest, TasksCreateRequestBuilder> {
  @BuiltValueField(wireName: r'title')
  String get title;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'projectId')
  String? get projectId;

  @BuiltValueField(wireName: r'dueDate')
  Date? get dueDate;

  @BuiltValueField(wireName: r'priority')
  num? get priority;

  @BuiltValueField(wireName: r'recurrence')
  TasksCreateRequestRecurrenceEnum? get recurrence;
  // enum recurrenceEnum {  daily,  weekdays,  weekly,  monthly,  };

  @BuiltValueField(wireName: r'labelIds')
  BuiltList<String>? get labelIds;

  @BuiltValueField(wireName: r'parentId')
  String? get parentId;

  TasksCreateRequest._();

  factory TasksCreateRequest([void updates(TasksCreateRequestBuilder b)]) = _$TasksCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TasksCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TasksCreateRequest> get serializer => _$TasksCreateRequestSerializer();
}

class _$TasksCreateRequestSerializer implements PrimitiveSerializer<TasksCreateRequest> {
  @override
  final Iterable<Type> types = const [TasksCreateRequest, _$TasksCreateRequest];

  @override
  final String wireName = r'TasksCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TasksCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'title';
    yield serializers.serialize(
      object.title,
      specifiedType: const FullType(String),
    );
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType(String),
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
        specifiedType: const FullType(Date),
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
        specifiedType: const FullType(TasksCreateRequestRecurrenceEnum),
      );
    }
    if (object.labelIds != null) {
      yield r'labelIds';
      yield serializers.serialize(
        object.labelIds,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.parentId != null) {
      yield r'parentId';
      yield serializers.serialize(
        object.parentId,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    TasksCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required TasksCreateRequestBuilder result,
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
            specifiedType: const FullType(String),
          ) as String;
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
            specifiedType: const FullType(Date),
          ) as Date;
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
            specifiedType: const FullType(TasksCreateRequestRecurrenceEnum),
          ) as TasksCreateRequestRecurrenceEnum;
          result.recurrence = valueDes;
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
            specifiedType: const FullType(String),
          ) as String;
          result.parentId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TasksCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TasksCreateRequestBuilder();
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

class TasksCreateRequestRecurrenceEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'daily')
  static const TasksCreateRequestRecurrenceEnum daily = _$tasksCreateRequestRecurrenceEnum_daily;
  @BuiltValueEnumConst(wireName: r'weekdays')
  static const TasksCreateRequestRecurrenceEnum weekdays = _$tasksCreateRequestRecurrenceEnum_weekdays;
  @BuiltValueEnumConst(wireName: r'weekly')
  static const TasksCreateRequestRecurrenceEnum weekly = _$tasksCreateRequestRecurrenceEnum_weekly;
  @BuiltValueEnumConst(wireName: r'monthly')
  static const TasksCreateRequestRecurrenceEnum monthly = _$tasksCreateRequestRecurrenceEnum_monthly;

  static Serializer<TasksCreateRequestRecurrenceEnum> get serializer => _$tasksCreateRequestRecurrenceEnumSerializer;

  const TasksCreateRequestRecurrenceEnum._(String name): super(name);

  static BuiltSet<TasksCreateRequestRecurrenceEnum> get values => _$tasksCreateRequestRecurrenceEnumValues;
  static TasksCreateRequestRecurrenceEnum valueOf(String name) => _$tasksCreateRequestRecurrenceEnumValueOf(name);
}

