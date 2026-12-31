//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/accounts_list200_response_accounts_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'accounts_list200_response.g.dart';

/// AccountsList200Response
///
/// Properties:
/// * [accounts] 
@BuiltValue()
abstract class AccountsList200Response implements Built<AccountsList200Response, AccountsList200ResponseBuilder> {
  @BuiltValueField(wireName: r'accounts')
  BuiltList<AccountsList200ResponseAccountsInner> get accounts;

  AccountsList200Response._();

  factory AccountsList200Response([void updates(AccountsList200ResponseBuilder b)]) = _$AccountsList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountsList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountsList200Response> get serializer => _$AccountsList200ResponseSerializer();
}

class _$AccountsList200ResponseSerializer implements PrimitiveSerializer<AccountsList200Response> {
  @override
  final Iterable<Type> types = const [AccountsList200Response, _$AccountsList200Response];

  @override
  final String wireName = r'AccountsList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'accounts';
    yield serializers.serialize(
      object.accounts,
      specifiedType: const FullType(BuiltList, [FullType(AccountsList200ResponseAccountsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountsList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountsList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'accounts':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(AccountsList200ResponseAccountsInner)]),
          ) as BuiltList<AccountsList200ResponseAccountsInner>;
          result.accounts.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountsList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountsList200ResponseBuilder();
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

