// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_register_complete_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthRegisterCompleteRequestLocaleEnum
    _$authRegisterCompleteRequestLocaleEnum_en =
    const AuthRegisterCompleteRequestLocaleEnum._('en');
const AuthRegisterCompleteRequestLocaleEnum
    _$authRegisterCompleteRequestLocaleEnum_fr =
    const AuthRegisterCompleteRequestLocaleEnum._('fr');
const AuthRegisterCompleteRequestLocaleEnum
    _$authRegisterCompleteRequestLocaleEnum_ar =
    const AuthRegisterCompleteRequestLocaleEnum._('ar');

AuthRegisterCompleteRequestLocaleEnum
    _$authRegisterCompleteRequestLocaleEnumValueOf(String name) {
  switch (name) {
    case 'en':
      return _$authRegisterCompleteRequestLocaleEnum_en;
    case 'fr':
      return _$authRegisterCompleteRequestLocaleEnum_fr;
    case 'ar':
      return _$authRegisterCompleteRequestLocaleEnum_ar;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthRegisterCompleteRequestLocaleEnum>
    _$authRegisterCompleteRequestLocaleEnumValues = BuiltSet<
        AuthRegisterCompleteRequestLocaleEnum>(const <AuthRegisterCompleteRequestLocaleEnum>[
  _$authRegisterCompleteRequestLocaleEnum_en,
  _$authRegisterCompleteRequestLocaleEnum_fr,
  _$authRegisterCompleteRequestLocaleEnum_ar,
]);

Serializer<AuthRegisterCompleteRequestLocaleEnum>
    _$authRegisterCompleteRequestLocaleEnumSerializer =
    _$AuthRegisterCompleteRequestLocaleEnumSerializer();

class _$AuthRegisterCompleteRequestLocaleEnumSerializer
    implements PrimitiveSerializer<AuthRegisterCompleteRequestLocaleEnum> {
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
  final Iterable<Type> types = const <Type>[
    AuthRegisterCompleteRequestLocaleEnum
  ];
  @override
  final String wireName = 'AuthRegisterCompleteRequestLocaleEnum';

  @override
  Object serialize(
          Serializers serializers, AuthRegisterCompleteRequestLocaleEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AuthRegisterCompleteRequestLocaleEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AuthRegisterCompleteRequestLocaleEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AuthRegisterCompleteRequest extends AuthRegisterCompleteRequest {
  @override
  final String token;
  @override
  final String password;
  @override
  final String? name;
  @override
  final AuthRegisterCompleteRequestLocaleEnum? locale;
  @override
  final String? currency;

  factory _$AuthRegisterCompleteRequest(
          [void Function(AuthRegisterCompleteRequestBuilder)? updates]) =>
      (AuthRegisterCompleteRequestBuilder()..update(updates))._build();

  _$AuthRegisterCompleteRequest._(
      {required this.token,
      required this.password,
      this.name,
      this.locale,
      this.currency})
      : super._();
  @override
  AuthRegisterCompleteRequest rebuild(
          void Function(AuthRegisterCompleteRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthRegisterCompleteRequestBuilder toBuilder() =>
      AuthRegisterCompleteRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthRegisterCompleteRequest &&
        token == other.token &&
        password == other.password &&
        name == other.name &&
        locale == other.locale &&
        currency == other.currency;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthRegisterCompleteRequest')
          ..add('token', token)
          ..add('password', password)
          ..add('name', name)
          ..add('locale', locale)
          ..add('currency', currency))
        .toString();
  }
}

class AuthRegisterCompleteRequestBuilder
    implements
        Builder<AuthRegisterCompleteRequest,
            AuthRegisterCompleteRequestBuilder> {
  _$AuthRegisterCompleteRequest? _$v;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AuthRegisterCompleteRequestLocaleEnum? _locale;
  AuthRegisterCompleteRequestLocaleEnum? get locale => _$this._locale;
  set locale(AuthRegisterCompleteRequestLocaleEnum? locale) =>
      _$this._locale = locale;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  AuthRegisterCompleteRequestBuilder() {
    AuthRegisterCompleteRequest._defaults(this);
  }

  AuthRegisterCompleteRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _token = $v.token;
      _password = $v.password;
      _name = $v.name;
      _locale = $v.locale;
      _currency = $v.currency;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthRegisterCompleteRequest other) {
    _$v = other as _$AuthRegisterCompleteRequest;
  }

  @override
  void update(void Function(AuthRegisterCompleteRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthRegisterCompleteRequest build() => _build();

  _$AuthRegisterCompleteRequest _build() {
    final _$result = _$v ??
        _$AuthRegisterCompleteRequest._(
          token: BuiltValueNullFieldError.checkNotNull(
              token, r'AuthRegisterCompleteRequest', 'token'),
          password: BuiltValueNullFieldError.checkNotNull(
              password, r'AuthRegisterCompleteRequest', 'password'),
          name: name,
          locale: locale,
          currency: currency,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
