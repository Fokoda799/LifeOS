//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'projects_create_request.g.dart';

/// ProjectsCreateRequest
///
/// Properties:
/// * [name] 
/// * [color] 
@BuiltValue()
abstract class ProjectsCreateRequest implements Built<ProjectsCreateRequest, ProjectsCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'color')
  ProjectsCreateRequestColorEnum? get color;
  // enum colorEnum {  teal,  blue,  indigo,  purple,  pink,  red,  orange,  amber,  green,  slate,  };

  ProjectsCreateRequest._();

  factory ProjectsCreateRequest([void updates(ProjectsCreateRequestBuilder b)]) = _$ProjectsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ProjectsCreateRequestBuilder b) => b
      ..color = const ProjectsCreateRequestColorEnum._('teal');

  @BuiltValueSerializer(custom: true)
  static Serializer<ProjectsCreateRequest> get serializer => _$ProjectsCreateRequestSerializer();
}

class _$ProjectsCreateRequestSerializer implements PrimitiveSerializer<ProjectsCreateRequest> {
  @override
  final Iterable<Type> types = const [ProjectsCreateRequest, _$ProjectsCreateRequest];

  @override
  final String wireName = r'ProjectsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ProjectsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    if (object.color != null) {
      yield r'color';
      yield serializers.serialize(
        object.color,
        specifiedType: const FullType(ProjectsCreateRequestColorEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ProjectsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ProjectsCreateRequestBuilder result,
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
            specifiedType: const FullType(ProjectsCreateRequestColorEnum),
          ) as ProjectsCreateRequestColorEnum;
          result.color = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ProjectsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ProjectsCreateRequestBuilder();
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

class ProjectsCreateRequestColorEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'teal')
  static const ProjectsCreateRequestColorEnum teal = _$projectsCreateRequestColorEnum_teal;
  @BuiltValueEnumConst(wireName: r'blue')
  static const ProjectsCreateRequestColorEnum blue = _$projectsCreateRequestColorEnum_blue;
  @BuiltValueEnumConst(wireName: r'indigo')
  static const ProjectsCreateRequestColorEnum indigo = _$projectsCreateRequestColorEnum_indigo;
  @BuiltValueEnumConst(wireName: r'purple')
  static const ProjectsCreateRequestColorEnum purple = _$projectsCreateRequestColorEnum_purple;
  @BuiltValueEnumConst(wireName: r'pink')
  static const ProjectsCreateRequestColorEnum pink = _$projectsCreateRequestColorEnum_pink;
  @BuiltValueEnumConst(wireName: r'red')
  static const ProjectsCreateRequestColorEnum red = _$projectsCreateRequestColorEnum_red;
  @BuiltValueEnumConst(wireName: r'orange')
  static const ProjectsCreateRequestColorEnum orange = _$projectsCreateRequestColorEnum_orange;
  @BuiltValueEnumConst(wireName: r'amber')
  static const ProjectsCreateRequestColorEnum amber = _$projectsCreateRequestColorEnum_amber;
  @BuiltValueEnumConst(wireName: r'green')
  static const ProjectsCreateRequestColorEnum green = _$projectsCreateRequestColorEnum_green;
  @BuiltValueEnumConst(wireName: r'slate')
  static const ProjectsCreateRequestColorEnum slate = _$projectsCreateRequestColorEnum_slate;

  static Serializer<ProjectsCreateRequestColorEnum> get serializer => _$projectsCreateRequestColorEnumSerializer;

  const ProjectsCreateRequestColorEnum._(String name): super(name);

  static BuiltSet<ProjectsCreateRequestColorEnum> get values => _$projectsCreateRequestColorEnumValues;
  static ProjectsCreateRequestColorEnum valueOf(String name) => _$projectsCreateRequestColorEnumValueOf(name);
}

