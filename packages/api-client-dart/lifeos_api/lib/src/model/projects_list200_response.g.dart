// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProjectsList200Response extends ProjectsList200Response {
  @override
  final BuiltList<ProjectsList200ResponseProjectsInner> projects;

  factory _$ProjectsList200Response(
          [void Function(ProjectsList200ResponseBuilder)? updates]) =>
      (ProjectsList200ResponseBuilder()..update(updates))._build();

  _$ProjectsList200Response._({required this.projects}) : super._();
  @override
  ProjectsList200Response rebuild(
          void Function(ProjectsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProjectsList200ResponseBuilder toBuilder() =>
      ProjectsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProjectsList200Response && projects == other.projects;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, projects.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProjectsList200Response')
          ..add('projects', projects))
        .toString();
  }
}

class ProjectsList200ResponseBuilder
    implements
        Builder<ProjectsList200Response, ProjectsList200ResponseBuilder> {
  _$ProjectsList200Response? _$v;

  ListBuilder<ProjectsList200ResponseProjectsInner>? _projects;
  ListBuilder<ProjectsList200ResponseProjectsInner> get projects =>
      _$this._projects ??= ListBuilder<ProjectsList200ResponseProjectsInner>();
  set projects(ListBuilder<ProjectsList200ResponseProjectsInner>? projects) =>
      _$this._projects = projects;

  ProjectsList200ResponseBuilder() {
    ProjectsList200Response._defaults(this);
  }

  ProjectsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _projects = $v.projects.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProjectsList200Response other) {
    _$v = other as _$ProjectsList200Response;
  }

  @override
  void update(void Function(ProjectsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProjectsList200Response build() => _build();

  _$ProjectsList200Response _build() {
    _$ProjectsList200Response _$result;
    try {
      _$result = _$v ??
          _$ProjectsList200Response._(
            projects: projects.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'projects';
        projects.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ProjectsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
