// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_teal =
    const ProjectsCreateRequestColorEnum._('teal');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_blue =
    const ProjectsCreateRequestColorEnum._('blue');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_indigo =
    const ProjectsCreateRequestColorEnum._('indigo');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_purple =
    const ProjectsCreateRequestColorEnum._('purple');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_pink =
    const ProjectsCreateRequestColorEnum._('pink');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_red =
    const ProjectsCreateRequestColorEnum._('red');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_orange =
    const ProjectsCreateRequestColorEnum._('orange');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_amber =
    const ProjectsCreateRequestColorEnum._('amber');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_green =
    const ProjectsCreateRequestColorEnum._('green');
const ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnum_slate =
    const ProjectsCreateRequestColorEnum._('slate');

ProjectsCreateRequestColorEnum _$projectsCreateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$projectsCreateRequestColorEnum_teal;
    case 'blue':
      return _$projectsCreateRequestColorEnum_blue;
    case 'indigo':
      return _$projectsCreateRequestColorEnum_indigo;
    case 'purple':
      return _$projectsCreateRequestColorEnum_purple;
    case 'pink':
      return _$projectsCreateRequestColorEnum_pink;
    case 'red':
      return _$projectsCreateRequestColorEnum_red;
    case 'orange':
      return _$projectsCreateRequestColorEnum_orange;
    case 'amber':
      return _$projectsCreateRequestColorEnum_amber;
    case 'green':
      return _$projectsCreateRequestColorEnum_green;
    case 'slate':
      return _$projectsCreateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProjectsCreateRequestColorEnum>
    _$projectsCreateRequestColorEnumValues = BuiltSet<
        ProjectsCreateRequestColorEnum>(const <ProjectsCreateRequestColorEnum>[
  _$projectsCreateRequestColorEnum_teal,
  _$projectsCreateRequestColorEnum_blue,
  _$projectsCreateRequestColorEnum_indigo,
  _$projectsCreateRequestColorEnum_purple,
  _$projectsCreateRequestColorEnum_pink,
  _$projectsCreateRequestColorEnum_red,
  _$projectsCreateRequestColorEnum_orange,
  _$projectsCreateRequestColorEnum_amber,
  _$projectsCreateRequestColorEnum_green,
  _$projectsCreateRequestColorEnum_slate,
]);

Serializer<ProjectsCreateRequestColorEnum>
    _$projectsCreateRequestColorEnumSerializer =
    _$ProjectsCreateRequestColorEnumSerializer();

class _$ProjectsCreateRequestColorEnumSerializer
    implements PrimitiveSerializer<ProjectsCreateRequestColorEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'teal': 'teal',
    'blue': 'blue',
    'indigo': 'indigo',
    'purple': 'purple',
    'pink': 'pink',
    'red': 'red',
    'orange': 'orange',
    'amber': 'amber',
    'green': 'green',
    'slate': 'slate',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'teal': 'teal',
    'blue': 'blue',
    'indigo': 'indigo',
    'purple': 'purple',
    'pink': 'pink',
    'red': 'red',
    'orange': 'orange',
    'amber': 'amber',
    'green': 'green',
    'slate': 'slate',
  };

  @override
  final Iterable<Type> types = const <Type>[ProjectsCreateRequestColorEnum];
  @override
  final String wireName = 'ProjectsCreateRequestColorEnum';

  @override
  Object serialize(
          Serializers serializers, ProjectsCreateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProjectsCreateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProjectsCreateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProjectsCreateRequest extends ProjectsCreateRequest {
  @override
  final String name;
  @override
  final ProjectsCreateRequestColorEnum? color;

  factory _$ProjectsCreateRequest(
          [void Function(ProjectsCreateRequestBuilder)? updates]) =>
      (ProjectsCreateRequestBuilder()..update(updates))._build();

  _$ProjectsCreateRequest._({required this.name, this.color}) : super._();
  @override
  ProjectsCreateRequest rebuild(
          void Function(ProjectsCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectsCreateRequestBuilder toBuilder() =>
      ProjectsCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectsCreateRequest &&
        name == other.name &&
        color == other.color;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProjectsCreateRequest')
          ..add('name', name)
          ..add('color', color))
        .toString();
  }
}

class ProjectsCreateRequestBuilder
    implements Builder<ProjectsCreateRequest, ProjectsCreateRequestBuilder> {
  _$ProjectsCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ProjectsCreateRequestColorEnum? _color;
  ProjectsCreateRequestColorEnum? get color => _$this._color;
  set color(ProjectsCreateRequestColorEnum? color) => _$this._color = color;

  ProjectsCreateRequestBuilder() {
    ProjectsCreateRequest._defaults(this);
  }

  ProjectsCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _color = $v.color;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectsCreateRequest other) {
    _$v = other as _$ProjectsCreateRequest;
  }

  @override
  void update(void Function(ProjectsCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectsCreateRequest build() => _build();

  _$ProjectsCreateRequest _build() {
    final _$result = _$v ??
        _$ProjectsCreateRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'ProjectsCreateRequest', 'name'),
          color: color,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
