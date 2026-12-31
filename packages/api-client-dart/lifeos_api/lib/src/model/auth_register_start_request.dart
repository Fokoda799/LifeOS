//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_register_start_request.g.dart';

/// AuthRegisterStartRequest
///
/// Properties:
/// * [email] 
/// * [locale] 
@BuiltValue()
abstract class AuthRegisterStartRequest implements Built<AuthRegisterStartRequest, AuthRegisterStartRequestBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'locale')
  AuthRegisterStartRequestLocaleEnum? get locale;
  // enum localeEnum {  en,  fr,  ar,  };

  AuthRegisterStartRequest._();

  factory AuthRegisterStartRequest([void updates(AuthRegisterStartRequestBuilder b)]) = _$AuthRegisterStartRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthRegisterStartRequestBuilder b) => b
      ..locale = const AuthRegisterStartRequestLocaleEnum._('en');

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthRegisterStartRequest> get serializer => _$AuthRegisterStartRequestSerializer();
}

class _$AuthRegisterStartRequestSerializer implements PrimitiveSerializer<AuthRegisterStartRequest> {
  @override
  final Iterable<Type> types = const [AuthRegisterStartRequest, _$AuthRegisterStartRequest];

  @override
  final String wireName = r'AuthRegisterStartRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthRegisterStartRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.locale != null) {
      yield r'locale';
      yield serializers.serialize(
        object.locale,
        specifiedType: const FullType(AuthRegisterStartRequestLocaleEnum),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthRegisterStartRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthRegisterStartRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'locale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthRegisterStartRequestLocaleEnum),
          ) as AuthRegisterStartRequestLocaleEnum;
          result.locale = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthRegisterStartRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthRegisterStartRequestBuilder();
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

class AuthRegisterStartRequestLocaleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'en')
  static const AuthRegisterStartRequestLocaleEnum en = _$authRegisterStartRequestLocaleEnum_en;
  @BuiltValueEnumConst(wireName: r'fr')
  static const AuthRegisterStartRequestLocaleEnum fr = _$authRegisterStartRequestLocaleEnum_fr;
  @BuiltValueEnumConst(wireName: r'ar')
  static const AuthRegisterStartRequestLocaleEnum ar = _$authRegisterStartRequestLocaleEnum_ar;

  static Serializer<AuthRegisterStartRequestLocaleEnum> get serializer => _$authRegisterStartRequestLocaleEnumSerializer;

  const AuthRegisterStartRequestLocaleEnum._(String name): super(name);

  static BuiltSet<AuthRegisterStartRequestLocaleEnum> get values => _$authRegisterStartRequestLocaleEnumValues;
  static AuthRegisterStartRequestLocaleEnum valueOf(String name) => _$authRegisterStartRequestLocaleEnumValueOf(name);
}

