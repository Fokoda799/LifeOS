// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'goals_contributions200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GoalsContributions200Response extends GoalsContributions200Response {
  @override
  final BuiltList<GoalsContributions200ResponseContributionsInner>
      contributions;

  factory _$GoalsContributions200Response(
          [void Function(GoalsContributions200ResponseBuilder)? updates]) =>
      (GoalsContributions200ResponseBuilder()..update(updates))._build();

  _$GoalsContributions200Response._({required this.contributions}) : super._();
  @override
  GoalsContributions200Response rebuild(
          void Function(GoalsContributions200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GoalsContributions200ResponseBuilder toBuilder() =>
      GoalsContributions200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GoalsContributions200Response &&
        contributions == other.contributions;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contributions.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GoalsContributions200Response')
          ..add('contributions', contributions))
        .toString();
  }
}

class GoalsContributions200ResponseBuilder
    implements
        Builder<GoalsContributions200Response,
            GoalsContributions200ResponseBuilder> {
  _$GoalsContributions200Response? _$v;

  ListBuilder<GoalsContributions200ResponseContributionsInner>? _contributions;
  ListBuilder<GoalsContributions200ResponseContributionsInner>
      get contributions => _$this._contributions ??=
          ListBuilder<GoalsContributions200ResponseContributionsInner>();
  set contributions(
          ListBuilder<GoalsContributions200ResponseContributionsInner>?
              contributions) =>
      _$this._contributions = contributions;

  GoalsContributions200ResponseBuilder() {
    GoalsContributions200Response._defaults(this);
  }

  GoalsContributions200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contributions = $v.contributions.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GoalsContributions200Response other) {
    _$v = other as _$GoalsContributions200Response;
  }

  @override
  void update(void Function(GoalsContributions200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GoalsContributions200Response build() => _build();

  _$GoalsContributions200Response _build() {
    _$GoalsContributions200Response _$result;
    try {
      _$result = _$v ??
          _$GoalsContributions200Response._(
            contributions: contributions.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'contributions';
        contributions.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'GoalsContributions200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
