// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_list200_response_projects_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_teal =
    const ProjectsList200ResponseProjectsInnerColorEnum._('teal');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_blue =
    const ProjectsList200ResponseProjectsInnerColorEnum._('blue');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_indigo =
    const ProjectsList200ResponseProjectsInnerColorEnum._('indigo');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_purple =
    const ProjectsList200ResponseProjectsInnerColorEnum._('purple');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_pink =
    const ProjectsList200ResponseProjectsInnerColorEnum._('pink');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_red =
    const ProjectsList200ResponseProjectsInnerColorEnum._('red');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_orange =
    const ProjectsList200ResponseProjectsInnerColorEnum._('orange');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_amber =
    const ProjectsList200ResponseProjectsInnerColorEnum._('amber');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_green =
    const ProjectsList200ResponseProjectsInnerColorEnum._('green');
const ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnum_slate =
    const ProjectsList200ResponseProjectsInnerColorEnum._('slate');

ProjectsList200ResponseProjectsInnerColorEnum
    _$projectsList200ResponseProjectsInnerColorEnumValueOf(String name) {
  switch (name) {
    case 'teal':
      return _$projectsList200ResponseProjectsInnerColorEnum_teal;
    case 'blue':
      return _$projectsList200ResponseProjectsInnerColorEnum_blue;
    case 'indigo':
      return _$projectsList200ResponseProjectsInnerColorEnum_indigo;
    case 'purple':
      return _$projectsList200ResponseProjectsInnerColorEnum_purple;
    case 'pink':
      return _$projectsList200ResponseProjectsInnerColorEnum_pink;
    case 'red':
      return _$projectsList200ResponseProjectsInnerColorEnum_red;
    case 'orange':
      return _$projectsList200ResponseProjectsInnerColorEnum_orange;
    case 'amber':
      return _$projectsList200ResponseProjectsInnerColorEnum_amber;
    case 'green':
      return _$projectsList200ResponseProjectsInnerColorEnum_green;
    case 'slate':
      return _$projectsList200ResponseProjectsInnerColorEnum_slate;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProjectsList200ResponseProjectsInnerColorEnum>
    _$projectsList200ResponseProjectsInnerColorEnumValues = BuiltSet<
        ProjectsList200ResponseProjectsInnerColorEnum>(const <ProjectsList200ResponseProjectsInnerColorEnum>[
  _$projectsList200ResponseProjectsInnerColorEnum_teal,
  _$projectsList200ResponseProjectsInnerColorEnum_blue,
  _$projectsList200ResponseProjectsInnerColorEnum_indigo,
  _$projectsList200ResponseProjectsInnerColorEnum_purple,
  _$projectsList200ResponseProjectsInnerColorEnum_pink,
  _$projectsList200ResponseProjectsInnerColorEnum_red,
  _$projectsList200ResponseProjectsInnerColorEnum_orange,
  _$projectsList200ResponseProjectsInnerColorEnum_amber,
  _$projectsList200ResponseProjectsInnerColorEnum_green,
  _$projectsList200ResponseProjectsInnerColorEnum_slate,
]);

Serializer<ProjectsList200ResponseProjectsInnerColorEnum>
    _$projectsList200ResponseProjectsInnerColorEnumSerializer =
    _$ProjectsList200ResponseProjectsInnerColorEnumSerializer();

class _$ProjectsList200ResponseProjectsInnerColorEnumSerializer
    implements
        PrimitiveSerializer<ProjectsList200ResponseProjectsInnerColorEnum> {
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
  final Iterable<Type> types = const <Type>[
    ProjectsList200ResponseProjectsInnerColorEnum
  ];
  @override
  final String wireName = 'ProjectsList200ResponseProjectsInnerColorEnum';

  @override
  Object serialize(Serializers serializers,
          ProjectsList200ResponseProjectsInnerColorEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProjectsList200ResponseProjectsInnerColorEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProjectsList200ResponseProjectsInnerColorEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProjectsList200ResponseProjectsInner
    extends ProjectsList200ResponseProjectsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final ProjectsList200ResponseProjectsInnerColorEnum color;
  @override
  final int openTasks;
  @override
  final DateTime? archivedAt;
  @override
  final DateTime createdAt;

  factory _$ProjectsList200ResponseProjectsInner(
          [void Function(ProjectsList200ResponseProjectsInnerBuilder)?
              updates]) =>
      (ProjectsList200ResponseProjectsInnerBuilder()..update(updates))._build();

  _$ProjectsList200ResponseProjectsInner._(
      {required this.id,
      required this.name,
      required this.color,
      required this.openTasks,
      this.archivedAt,
      required this.createdAt})
      : super._();
  @override
  ProjectsList200ResponseProjectsInner rebuild(
          void Function(ProjectsList200ResponseProjectsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectsList200ResponseProjectsInnerBuilder toBuilder() =>
      ProjectsList200ResponseProjectsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectsList200ResponseProjectsInner &&
        id == other.id &&
        name == other.name &&
        color == other.color &&
        openTasks == other.openTasks &&
        archivedAt == other.archivedAt &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, color.hashCode);
    _$hash = $jc(_$hash, openTasks.hashCode);
    _$hash = $jc(_$hash, archivedAt.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProjectsList200ResponseProjectsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('color', color)
          ..add('openTasks', openTasks)
          ..add('archivedAt', archivedAt)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class ProjectsList200ResponseProjectsInnerBuilder
    implements
        Builder<ProjectsList200ResponseProjectsInner,
            ProjectsList200ResponseProjectsInnerBuilder> {
  _$ProjectsList200ResponseProjectsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  ProjectsList200ResponseProjectsInnerColorEnum? _color;
  ProjectsList200ResponseProjectsInnerColorEnum? get color => _$this._color;
  set color(ProjectsList200ResponseProjectsInnerColorEnum? color) =>
      _$this._color = color;

  int? _openTasks;
  int? get openTasks => _$this._openTasks;
  set openTasks(int? openTasks) => _$this._openTasks = openTasks;

  DateTime? _archivedAt;
  DateTime? get archivedAt => _$this._archivedAt;
  set archivedAt(DateTime? archivedAt) => _$this._archivedAt = archivedAt;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  ProjectsList200ResponseProjectsInnerBuilder() {
    ProjectsList200ResponseProjectsInner._defaults(this);
  }

  ProjectsList200ResponseProjectsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _color = $v.color;
      _openTasks = $v.openTasks;
      _archivedAt = $v.archivedAt;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectsList200ResponseProjectsInner other) {
    _$v = other as _$ProjectsList200ResponseProjectsInner;
  }

  @override
  void update(
      void Function(ProjectsList200ResponseProjectsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectsList200ResponseProjectsInner build() => _build();

  _$ProjectsList200ResponseProjectsInner _build() {
    final _$result = _$v ??
        _$ProjectsList200ResponseProjectsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'ProjectsList200ResponseProjectsInner', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'ProjectsList200ResponseProjectsInner', 'name'),
          color: BuiltValueNullFieldError.checkNotNull(
              color, r'ProjectsList200ResponseProjectsInner', 'color'),
          openTasks: BuiltValueNullFieldError.checkNotNull(
              openTasks, r'ProjectsList200ResponseProjectsInner', 'openTasks'),
          archivedAt: archivedAt,
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'ProjectsList200ResponseProjectsInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
