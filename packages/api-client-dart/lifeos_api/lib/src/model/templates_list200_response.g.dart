// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesList200Response extends TemplatesList200Response {
  @override
  final BuiltList<TemplatesList200ResponseTemplatesInner> templates;

  factory _$TemplatesList200Response(
          [void Function(TemplatesList200ResponseBuilder)? updates]) =>
      (TemplatesList200ResponseBuilder()..update(updates))._build();

  _$TemplatesList200Response._({required this.templates}) : super._();
  @override
  TemplatesList200Response rebuild(
          void Function(TemplatesList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesList200ResponseBuilder toBuilder() =>
      TemplatesList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesList200Response && templates == other.templates;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, templates.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TemplatesList200Response')
          ..add('templates', templates))
        .toString();
  }
}

class TemplatesList200ResponseBuilder
    implements
        Builder<TemplatesList200Response, TemplatesList200ResponseBuilder> {
  _$TemplatesList200Response? _$v;

  ListBuilder<TemplatesList200ResponseTemplatesInner>? _templates;
  ListBuilder<TemplatesList200ResponseTemplatesInner> get templates =>
      _$this._templates ??=
          ListBuilder<TemplatesList200ResponseTemplatesInner>();
  set templates(
          ListBuilder<TemplatesList200ResponseTemplatesInner>? templates) =>
      _$this._templates = templates;

  TemplatesList200ResponseBuilder() {
    TemplatesList200Response._defaults(this);
  }

  TemplatesList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _templates = $v.templates.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TemplatesList200Response other) {
    _$v = other as _$TemplatesList200Response;
  }

  @override
  void update(void Function(TemplatesList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesList200Response build() => _build();

  _$TemplatesList200Response _build() {
    _$TemplatesList200Response _$result;
    try {
      _$result = _$v ??
          _$TemplatesList200Response._(
            templates: templates.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'templates';
        templates.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TemplatesList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
