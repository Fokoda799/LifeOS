//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'projects_update_request.g.dart';

/// ProjectsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
/// * [archived] 
@BuiltValue()
abstract class ProjectsUpdateRequest implements Built<ProjectsUpdateRequest, ProjectsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'color')
  ProjectsUpdateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  @BuiltValueField(wireName: r'archived')
  bool? get archived;

  ProjectsUpdateRequest._();

  factory ProjectsUpdateRequest([void updates(ProjectsUpdateRequestBuilder b)]) = _$ProjectsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProjectsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ProjectsUpdateRequest> get serializer => _$ProjectsUpdateRequestSerializer();
}

class _$ProjectsUpdateRequestSerializer implements PrimitiveSerializer<ProjectsUpdateRequest> {
  @override
  final Iterable<Type> types = const [ProjectsUpdateRequest, _$ProjectsUpdateRequest];

  @override
  final String wireName = r'ProjectsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProjectsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(ProjectsUpdateRequestColorEnum),
      );
    }
    if (object.archived != null) {
      yield r'archived';
      yield serializers.serialize(
        object.archived,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProjectsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProjectsUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(ProjectsUpdateRequestColorEnum),
          ) as ProjectsUpdateRequestColorEnum;
          result.color = valueDes;
          break;
        case r'archived':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.archived = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProjectsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProjectsUpdateRequestBuilder();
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

class ProjectsUpdateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const ProjectsUpdateRequestColorEnum teal = _$projectsUpdateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const ProjectsUpdateRequestColorEnum blue = _$projectsUpdateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const ProjectsUpdateRequestColorEnum indigo = _$projectsUpdateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const ProjectsUpdateRequestColorEnum purple = _$projectsUpdateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const ProjectsUpdateRequestColorEnum pink = _$projectsUpdateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const ProjectsUpdateRequestColorEnum red = _$projectsUpdateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const ProjectsUpdateRequestColorEnum orange = _$projectsUpdateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const ProjectsUpdateRequestColorEnum amber = _$projectsUpdateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const ProjectsUpdateRequestColorEnum green = _$projectsUpdateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const ProjectsUpdateRequestColorEnum slate = _$projectsUpdateRequestColorEnum_slate;

  static Serializer<ProjectsUpdateRequestColorEnum> get serializer => _$projectsUpdateRequestColorEnumSerializer;

  const ProjectsUpdateRequestColorEnum._(String name): super(name);

  static BuiltSet<ProjectsUpdateRequestColorEnum> get values => _$projectsUpdateRequestColorEnumValues;
  static ProjectsUpdateRequestColorEnum valueOf(String name) => _$projectsUpdateRequestColorEnumValueOf(name);
}

