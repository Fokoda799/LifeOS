//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'projects_list200_response_projects_inner.g.dart';

/// ProjectsList200ResponseProjectsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [color] 
/// * [openTasks] 
/// * [archivedAt] 
/// * [createdAt] 
@BuiltValue()
abstract class ProjectsList200ResponseProjectsInner implements Built<ProjectsList200ResponseProjectsInner, ProjectsList200ResponseProjectsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  ProjectsList200ResponseProjectsInnerColorEnum get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'openTasks')
  int get openTasks;

  @BuiltValueField(wireName: r'archivedAt')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  ProjectsList200ResponseProjectsInner._();

  factory ProjectsList200ResponseProjectsInner([void updates(ProjectsList200ResponseProjectsInnerBuilder b)]) = _$ProjectsList200ResponseProjectsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProjectsList200ResponseProjectsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProjectsList200ResponseProjectsInner> get serializer => _$ProjectsList200ResponseProjectsInnerSerializer();
}

class _$ProjectsList200ResponseProjectsInnerSerializer implements PrimitiveSerializer<ProjectsList200ResponseProjectsInner> {
  @override
  final Iterable<Type> types = const [ProjectsList200ResponseProjectsInner, _$ProjectsList200ResponseProjectsInner];

  @override
  final String wireName = r'ProjectsList200ResponseProjectsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProjectsList200ResponseProjectsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'color';
    yield serializers.serialize(
      object.color,
      specifiedType: const FullType(ProjectsList200ResponseProjectsInnerColorEnum),
    );
    yield r'openTasks';
    yield serializers.serialize(
      object.openTasks,
      specifiedType: const FullType(int),
    );
    yield r'archivedAt';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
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
    ProjectsList200ResponseProjectsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProjectsList200ResponseProjectsInnerBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'color':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ProjectsList200ResponseProjectsInnerColorEnum),
          ) as ProjectsList200ResponseProjectsInnerColorEnum;
          result.color = valueDes;
          break;
        case r'openTasks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.openTasks = valueDes;
          break;
        case r'archivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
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
  ProjectsList200ResponseProjectsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProjectsList200ResponseProjectsInnerBuilder();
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

class ProjectsList200ResponseProjectsInnerColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const ProjectsList200ResponseProjectsInnerColorEnum teal = _$projectsList200ResponseProjectsInnerColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const ProjectsList200ResponseProjectsInnerColorEnum blue = _$projectsList200ResponseProjectsInnerColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const ProjectsList200ResponseProjectsInnerColorEnum indigo = _$projectsList200ResponseProjectsInnerColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const ProjectsList200ResponseProjectsInnerColorEnum purple = _$projectsList200ResponseProjectsInnerColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const ProjectsList200ResponseProjectsInnerColorEnum pink = _$projectsList200ResponseProjectsInnerColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const ProjectsList200ResponseProjectsInnerColorEnum red = _$projectsList200ResponseProjectsInnerColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const ProjectsList200ResponseProjectsInnerColorEnum orange = _$projectsList200ResponseProjectsInnerColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const ProjectsList200ResponseProjectsInnerColorEnum amber = _$projectsList200ResponseProjectsInnerColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const ProjectsList200ResponseProjectsInnerColorEnum green = _$projectsList200ResponseProjectsInnerColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const ProjectsList200ResponseProjectsInnerColorEnum slate = _$projectsList200ResponseProjectsInnerColorEnum_slate;

  static Serializer<ProjectsList200ResponseProjectsInnerColorEnum> get serializer => _$projectsList200ResponseProjectsInnerColorEnumSerializer;

  const ProjectsList200ResponseProjectsInnerColorEnum._(String name): super(name);

  static BuiltSet<ProjectsList200ResponseProjectsInnerColorEnum> get values => _$projectsList200ResponseProjectsInnerColorEnumValues;
  static ProjectsList200ResponseProjectsInnerColorEnum valueOf(String name) => _$projectsList200ResponseProjectsInnerColorEnumValueOf(name);
}

