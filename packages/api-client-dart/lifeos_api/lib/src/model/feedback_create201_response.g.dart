// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedback_create201_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FeedbackCreate201Response extends FeedbackCreate201Response {
  @override
  final String id;

  factory _$FeedbackCreate201Response(
          [void Function(FeedbackCreate201ResponseBuilder)? updates]) =>
      (FeedbackCreate201ResponseBuilder()..update(updates))._build();

  _$FeedbackCreate201Response._({required this.id}) : super._();
  @override
  FeedbackCreate201Response rebuild(
          void Function(FeedbackCreate201ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FeedbackCreate201ResponseBuilder toBuilder() =>
      FeedbackCreate201ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FeedbackCreate201Response && id == other.id;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FeedbackCreate201Response')
          ..add('id', id))
        .toString();
  }
}

class FeedbackCreate201ResponseBuilder
    implements
        Builder<FeedbackCreate201Response, FeedbackCreate201ResponseBuilder> {
  _$FeedbackCreate201Response? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  FeedbackCreate201ResponseBuilder() {
    FeedbackCreate201Response._defaults(this);
  }

  FeedbackCreate201ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FeedbackCreate201Response other) {
    _$v = other as _$FeedbackCreate201Response;
  }

  @override
  void update(void Function(FeedbackCreate201ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FeedbackCreate201Response build() => _build();

  _$FeedbackCreate201Response _build() {
    final _$result = _$v ??
        _$FeedbackCreate201Response._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'FeedbackCreate201Response', 'id'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
