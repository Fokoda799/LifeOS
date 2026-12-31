// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_update_me_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UsersUpdateMeRequestLocaleEnum _$usersUpdateMeRequestLocaleEnum_en =
    const UsersUpdateMeRequestLocaleEnum._('en');
const UsersUpdateMeRequestLocaleEnum _$usersUpdateMeRequestLocaleEnum_fr =
    const UsersUpdateMeRequestLocaleEnum._('fr');
const UsersUpdateMeRequestLocaleEnum _$usersUpdateMeRequestLocaleEnum_ar =
    const UsersUpdateMeRequestLocaleEnum._('ar');

UsersUpdateMeRequestLocaleEnum _$usersUpdateMeRequestLocaleEnumValueOf(
    String name) {
  switch (name) {
    case 'en':
      return _$usersUpdateMeRequestLocaleEnum_en;
    case 'fr':
      return _$usersUpdateMeRequestLocaleEnum_fr;
    case 'ar':
      return _$usersUpdateMeRequestLocaleEnum_ar;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UsersUpdateMeRequestLocaleEnum>
    _$usersUpdateMeRequestLocaleEnumValues = BuiltSet<
        UsersUpdateMeRequestLocaleEnum>(const <UsersUpdateMeRequestLocaleEnum>[
  _$usersUpdateMeRequestLocaleEnum_en,
  _$usersUpdateMeRequestLocaleEnum_fr,
  _$usersUpdateMeRequestLocaleEnum_ar,
]);

const UsersUpdateMeRequestThemEnum _$usersUpdateMeRequestThemEnum_light =
    const UsersUpdateMeRequestThemEnum._('light');
const UsersUpdateMeRequestThemEnum _$usersUpdateMeRequestThemEnum_dark =
    const UsersUpdateMeRequestThemEnum._('dark');
const UsersUpdateMeRequestThemEnum _$usersUpdateMeRequestThemEnum_system =
    const UsersUpdateMeRequestThemEnum._('system');

UsersUpdateMeRequestThemEnum _$usersUpdateMeRequestThemEnumValueOf(
    String name) {
  switch (name) {
    case 'light':
      return _$usersUpdateMeRequestThemEnum_light;
    case 'dark':
      return _$usersUpdateMeRequestThemEnum_dark;
    case 'system':
      return _$usersUpdateMeRequestThemEnum_system;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UsersUpdateMeRequestThemEnum>
    _$usersUpdateMeRequestThemEnumValues =
    BuiltSet<UsersUpdateMeRequestThemEnum>(const <UsersUpdateMeRequestThemEnum>[
  _$usersUpdateMeRequestThemEnum_light,
  _$usersUpdateMeRequestThemEnum_dark,
  _$usersUpdateMeRequestThemEnum_system,
]);

Serializer<UsersUpdateMeRequestLocaleEnum>
    _$usersUpdateMeRequestLocaleEnumSerializer =
    _$UsersUpdateMeRequestLocaleEnumSerializer();
Serializer<UsersUpdateMeRequestThemEnum>
    _$usersUpdateMeRequestThemEnumSerializer =
    _$UsersUpdateMeRequestThemEnumSerializer();

class _$UsersUpdateMeRequestLocaleEnumSerializer
    implements PrimitiveSerializer<UsersUpdateMeRequestLocaleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'en': 'en',
    'fr': 'fr',
    'ar': 'ar',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'en': 'en',
    'fr': 'fr',
    'ar': 'ar',
  };

  @override
  final Iterable<Type> types = const <Type>[UsersUpdateMeRequestLocaleEnum];
  @override
  final String wireName = 'UsersUpdateMeRequestLocaleEnum';

  @override
  Object serialize(
          Serializers serializers, UsersUpdateMeRequestLocaleEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UsersUpdateMeRequestLocaleEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UsersUpdateMeRequestLocaleEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$UsersUpdateMeRequestThemEnumSerializer
    implements PrimitiveSerializer<UsersUpdateMeRequestThemEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'light': 'light',
    'dark': 'dark',
    'system': 'system',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'light': 'light',
    'dark': 'dark',
    'system': 'system',
  };

  @override
  final Iterable<Type> types = const <Type>[UsersUpdateMeRequestThemEnum];
  @override
  final String wireName = 'UsersUpdateMeRequestThemEnum';

  @override
  Object serialize(Serializers serializers, UsersUpdateMeRequestThemEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UsersUpdateMeRequestThemEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UsersUpdateMeRequestThemEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$UsersUpdateMeRequest extends UsersUpdateMeRequest {
  @override
  final String? name;
  @override
  final UsersUpdateMeRequestLocaleEnum? locale;
  @override
  final String? currency;
  @override
  final UsersUpdateMeRequestThemEnum? them;
  @override
  final bool? onboardingCompleted;

  factory _$UsersUpdateMeRequest(
          [void Function(UsersUpdateMeRequestBuilder)? updates]) =>
      (UsersUpdateMeRequestBuilder()..update(updates))._build();

  _$UsersUpdateMeRequest._(
      {this.name,
      this.locale,
      this.currency,
      this.them,
      this.onboardingCompleted})
      : super._();
  @override
  UsersUpdateMeRequest rebuild(
          void Function(UsersUpdateMeRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsersUpdateMeRequestBuilder toBuilder() =>
      UsersUpdateMeRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsersUpdateMeRequest &&
        name == other.name &&
        locale == other.locale &&
        currency == other.currency &&
        them == other.them &&
        onboardingCompleted == other.onboardingCompleted;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, them.hashCode);
    _$hash = $jc(_$hash, onboardingCompleted.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsersUpdateMeRequest')
          ..add('name', name)
          ..add('locale', locale)
          ..add('currency', currency)
          ..add('them', them)
          ..add('onboardingCompleted', onboardingCompleted))
        .toString();
  }
}

class UsersUpdateMeRequestBuilder
    implements Builder<UsersUpdateMeRequest, UsersUpdateMeRequestBuilder> {
  _$UsersUpdateMeRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  UsersUpdateMeRequestLocaleEnum? _locale;
  UsersUpdateMeRequestLocaleEnum? get locale => _$this._locale;
  set locale(UsersUpdateMeRequestLocaleEnum? locale) => _$this._locale = locale;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  UsersUpdateMeRequestThemEnum? _them;
  UsersUpdateMeRequestThemEnum? get them => _$this._them;
  set them(UsersUpdateMeRequestThemEnum? them) => _$this._them = them;

  bool? _onboardingCompleted;
  bool? get onboardingCompleted => _$this._onboardingCompleted;
  set onboardingCompleted(bool? onboardingCompleted) =>
      _$this._onboardingCompleted = onboardingCompleted;

  UsersUpdateMeRequestBuilder() {
    UsersUpdateMeRequest._defaults(this);
  }

  UsersUpdateMeRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _locale = $v.locale;
      _currency = $v.currency;
      _them = $v.them;
      _onboardingCompleted = $v.onboardingCompleted;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsersUpdateMeRequest other) {
    _$v = other as _$UsersUpdateMeRequest;
  }

  @override
  void update(void Function(UsersUpdateMeRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsersUpdateMeRequest build() => _build();

  _$UsersUpdateMeRequest _build() {
    final _$result = _$v ??
        _$UsersUpdateMeRequest._(
          name: name,
          locale: locale,
          currency: currency,
          them: them,
          onboardingCompleted: onboardingCompleted,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
