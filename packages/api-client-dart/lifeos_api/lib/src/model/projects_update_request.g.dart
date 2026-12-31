// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_teal =
    const ProjectsUpdateRequestColorEnum._('teal');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_blue =
    const ProjectsUpdateRequestColorEnum._('blue');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_indigo =
    const ProjectsUpdateRequestColorEnum._('indigo');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_purple =
    const ProjectsUpdateRequestColorEnum._('purple');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_pink =
    const ProjectsUpdateRequestColorEnum._('pink');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_red =
    const ProjectsUpdateRequestColorEnum._('red');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_orange =
    const ProjectsUpdateRequestColorEnum._('orange');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_amber =
    const ProjectsUpdateRequestColorEnum._('amber');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_green =
    const ProjectsUpdateRequestColorEnum._('green');
const ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnum_slate =
    const ProjectsUpdateRequestColorEnum._('slate');

ProjectsUpdateRequestColorEnum _$projectsUpdateRequestColorEnumValueOf(
    String name) {
  switch (name) {
    case 'teal':
      return _$projectsUpdateRequestColorEnum_teal;
    case 'blue':
      return _$projectsUpdateRequestColorEnum_blue;
    case 'indigo':
      return _$projectsUpdateRequestColorEnum_indigo;
    case 'purple':
      return _$projectsUpdateRequestColorEnum_purple;
    case 'pink':
      return _$projectsUpdateRequestColorEnum_pink;
    case 'red':
      return _$projectsUpdateRequestColorEnum_red;
    case 'orange':
      return _$projectsUpdateRequestColorEnum_orange;
    case 'amber':
      return _$projectsUpdateRequestColorEnum_amber;
    case 'green':
      return _$projectsUpdateRequestColorEnum_green;
    case 'slate':
      return _$projectsUpdateRequestColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProjectsUpdateRequestColorEnum>
    _$projectsUpdateRequestColorEnumValues = BuiltSet<
        ProjectsUpdateRequestColorEnum>(const <ProjectsUpdateRequestColorEnum>[
  _$projectsUpdateRequestColorEnum_teal,
  _$projectsUpdateRequestColorEnum_blue,
  _$projectsUpdateRequestColorEnum_indigo,
  _$projectsUpdateRequestColorEnum_purple,
  _$projectsUpdateRequestColorEnum_pink,
  _$projectsUpdateRequestColorEnum_red,
  _$projectsUpdateRequestColorEnum_orange,
  _$projectsUpdateRequestColorEnum_amber,
  _$projectsUpdateRequestColorEnum_green,
  _$projectsUpdateRequestColorEnum_slate,
]);

Serializer<ProjectsUpdateRequestColorEnum>
    _$projectsUpdateRequestColorEnumSerializer =
    _$ProjectsUpdateRequestColorEnumSerializer();

class _$ProjectsUpdateRequestColorEnumSerializer
    implements PrimitiveSerializer<ProjectsUpdateRequestColorEnum> {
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
  final Iterable<Type> types = const <Type>[ProjectsUpdateRequestColorEnum];
  @override
  final String wireName = 'ProjectsUpdateRequestColorEnum';

  @override
  Object serialize(
          Serializers serializers, ProjectsUpdateRequestColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProjectsUpdateRequestColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProjectsUpdateRequestColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProjectsUpdateRequest extends ProjectsUpdateRequest {
  @override
  final String? name;
  @override
  final ProjectsUpdateRequestColorEnum? color;
  @override
  final bool? archived;

  factory _$ProjectsUpdateRequest(
          [void Function(ProjectsUpdateRequestBuilder)? updates]) =>
      (ProjectsUpdateRequestBuilder()..update(updates))._build();

  _$ProjectsUpdateRequest._({this.name, this.color, this.archived}) : super._();
  @override
  ProjectsUpdateRequest rebuild(
          void Function(ProjectsUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectsUpdateRequestBuilder toBuilder() =>
      ProjectsUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectsUpdateRequest &&
        name == other.name &&
        color == other.color &&
        archived == other.archived;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, archived.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProjectsUpdateRequest')
          ..add('name', name)
          ..add('color', color)
          ..add('archived', archived))
        .toString();
  }
}

class ProjectsUpdateRequestBuilder
    implements Builder<ProjectsUpdateRequest, ProjectsUpdateRequestBuilder> {
  _$ProjectsUpdateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ProjectsUpdateRequestColorEnum? _color;
  ProjectsUpdateRequestColorEnum? get color => _$this._color;
  set color(ProjectsUpdateRequestColorEnum? color) => _$this._color = color;

  bool? _archived;
  bool? get archived => _$this._archived;
  set archived(bool? archived) => _$this._archived = archived;

  ProjectsUpdateRequestBuilder() {
    ProjectsUpdateRequest._defaults(this);
  }

  ProjectsUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _color = $v.color;
      _archived = $v.archived;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectsUpdateRequest other) {
    _$v = other as _$ProjectsUpdateRequest;
  }

  @override
  void update(void Function(ProjectsUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectsUpdateRequest build() => _build();

  _$ProjectsUpdateRequest _build() {
    final _$result = _$v ??
        _$ProjectsUpdateRequest._(
          name: name,
          color: color,
          archived: archived,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
