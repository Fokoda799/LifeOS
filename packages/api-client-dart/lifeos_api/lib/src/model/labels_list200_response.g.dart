// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'labels_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LabelsList200Response extends LabelsList200Response {
  @override
  final BuiltList<LabelsList200ResponseLabelsInner> labels;

  factory _$LabelsList200Response(
          [void Function(LabelsList200ResponseBuilder)? updates]) =>
      (LabelsList200ResponseBuilder()..update(updates))._build();

  _$LabelsList200Response._({required this.labels}) : super._();
  @override
  LabelsList200Response rebuild(
          void Function(LabelsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LabelsList200ResponseBuilder toBuilder() =>
      LabelsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LabelsList200Response && labels == other.labels;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, labels.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LabelsList200Response')
          ..add('labels', labels))
        .toString();
  }
}

class LabelsList200ResponseBuilder
    implements Builder<LabelsList200Response, LabelsList200ResponseBuilder> {
  _$LabelsList200Response? _$v;

  ListBuilder<LabelsList200ResponseLabelsInner>? _labels;
  ListBuilder<LabelsList200ResponseLabelsInner> get labels =>
      _$this._labels ??= ListBuilder<LabelsList200ResponseLabelsInner>();
  set labels(ListBuilder<LabelsList200ResponseLabelsInner>? labels) =>
      _$this._labels = labels;

  LabelsList200ResponseBuilder() {
    LabelsList200Response._defaults(this);
  }

  LabelsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _labels = $v.labels.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LabelsList200Response other) {
    _$v = other as _$LabelsList200Response;
  }

  @override
  void update(void Function(LabelsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LabelsList200Response build() => _build();

  _$LabelsList200Response _build() {
    _$LabelsList200Response _$result;
    try {
      _$result = _$v ??
          _$LabelsList200Response._(
            labels: labels.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'labels';
        labels.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'LabelsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
