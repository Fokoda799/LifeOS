// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tools_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserToolsList200Response extends UserToolsList200Response {
  @override
  final BuiltList<UserToolsList200ResponseToolsInner> tools;

  factory _$UserToolsList200Response(
          [void Function(UserToolsList200ResponseBuilder)? updates]) =>
      (UserToolsList200ResponseBuilder()..update(updates))._build();

  _$UserToolsList200Response._({required this.tools}) : super._();
  @override
  UserToolsList200Response rebuild(
          void Function(UserToolsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserToolsList200ResponseBuilder toBuilder() =>
      UserToolsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserToolsList200Response && tools == other.tools;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tools.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserToolsList200Response')
          ..add('tools', tools))
        .toString();
  }
}

class UserToolsList200ResponseBuilder
    implements
        Builder<UserToolsList200Response, UserToolsList200ResponseBuilder> {
  _$UserToolsList200Response? _$v;

  ListBuilder<UserToolsList200ResponseToolsInner>? _tools;
  ListBuilder<UserToolsList200ResponseToolsInner> get tools =>
      _$this._tools ??= ListBuilder<UserToolsList200ResponseToolsInner>();
  set tools(ListBuilder<UserToolsList200ResponseToolsInner>? tools) =>
      _$this._tools = tools;

  UserToolsList200ResponseBuilder() {
    UserToolsList200Response._defaults(this);
  }

  UserToolsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tools = $v.tools.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserToolsList200Response other) {
    _$v = other as _$UserToolsList200Response;
  }

  @override
  void update(void Function(UserToolsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserToolsList200Response build() => _build();

  _$UserToolsList200Response _build() {
    _$UserToolsList200Response _$result;
    try {
      _$result = _$v ??
          _$UserToolsList200Response._(
            tools: tools.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tools';
        tools.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UserToolsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
