//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_register_complete_request.g.dart';

/// AuthRegisterCompleteRequest
///
/// Properties:
/// * [token] 
/// * [password] 
/// * [name] 
/// * [locale] 
/// * [currency] 
@BuiltValue()
abstract class AuthRegisterCompleteRequest implements Built<AuthRegisterCompleteRequest, AuthRegisterCompleteRequestBuilder> {
  @BuiltValueField(wireName: r'token')
  String get token;

  @BuiltValueField(wireName: r'password')
  String get password;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'locale')
  AuthRegisterCompleteRequestLocaleEnum? get locale;
  // enum localeEnum {  en,  fr,  ar,  };

  @BuiltValueField(wireName: r'currency')
  String? get currency;

  AuthRegisterCompleteRequest._();

  factory AuthRegisterCompleteRequest([void updates(AuthRegisterCompleteRequestBuilder b)]) = _$AuthRegisterCompleteRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthRegisterCompleteRequestBuilder b) => b
      ..locale = const AuthRegisterCompleteRequestLocaleEnum._('en')
      ..currency = 'MAD';

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthRegisterCompleteRequest> get serializer => _$AuthRegisterCompleteRequestSerializer();
}

class _$AuthRegisterCompleteRequestSerializer implements PrimitiveSerializer<AuthRegisterCompleteRequest> {
  @override
  final Iterable<Type> types = const [AuthRegisterCompleteRequest, _$AuthRegisterCompleteRequest];

  @override
  final String wireName = r'AuthRegisterCompleteRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthRegisterCompleteRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'token';
    yield serializers.serialize(
      object.token,
      specifiedType: const FullType(String),
    );
    yield r'password';
    yield serializers.serialize(
      object.password,
      specifiedType: const FullType(String),
    );
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.locale != null) {
      yield r'locale';
      yield serializers.serialize(
        object.locale,
        specifiedType: const FullType(AuthRegisterCompleteRequestLocaleEnum),
      );
    }
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthRegisterCompleteRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthRegisterCompleteRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'token':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.token = valueDes;
          break;
        case r'password':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.password = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'locale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthRegisterCompleteRequestLocaleEnum),
          ) as AuthRegisterCompleteRequestLocaleEnum;
          result.locale = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthRegisterCompleteRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthRegisterCompleteRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class AuthRegisterCompleteRequestLocaleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'en')
  static const AuthRegisterCompleteRequestLocaleEnum en = _$authRegisterCompleteRequestLocaleEnum_en;
  @BuiltValueEnumConst(wireName: r'fr')
  static const AuthRegisterCompleteRequestLocaleEnum fr = _$authRegisterCompleteRequestLocaleEnum_fr;
  @BuiltValueEnumConst(wireName: r'ar')
  static const AuthRegisterCompleteRequestLocaleEnum ar = _$authRegisterCompleteRequestLocaleEnum_ar;

  static Serializer<AuthRegisterCompleteRequestLocaleEnum> get serializer => _$authRegisterCompleteRequestLocaleEnumSerializer;

  const AuthRegisterCompleteRequestLocaleEnum._(String name): super(name);

  static BuiltSet<AuthRegisterCompleteRequestLocaleEnum> get values => _$authRegisterCompleteRequestLocaleEnumValues;
  static AuthRegisterCompleteRequestLocaleEnum valueOf(String name) => _$authRegisterCompleteRequestLocaleEnumValueOf(name);
}

