//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'accounts_create_request.g.dart';

/// AccountsCreateRequest
///
/// Properties:
/// * [name] 
/// * [type] 
/// * [currency] - Defaults to the user's currency
/// * [openingBalance] 
@BuiltValue()
abstract class AccountsCreateRequest implements Built<AccountsCreateRequest, AccountsCreateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  AccountsCreateRequestTypeEnum get type;
  // enum typeEnum {  cash,  bank,  savings,  credit_card,  e_wallet,  };

  /// Defaults to the user's currency
  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'openingBalance')
  String? get openingBalance;

  AccountsCreateRequest._();

  factory AccountsCreateRequest([void updates(AccountsCreateRequestBuilder b)]) = _$AccountsCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountsCreateRequestBuilder b) => b
      ..openingBalance = '0';

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountsCreateRequest> get serializer => _$AccountsCreateRequestSerializer();
}

class _$AccountsCreateRequestSerializer implements PrimitiveSerializer<AccountsCreateRequest> {
  @override
  final Iterable<Type> types = const [AccountsCreateRequest, _$AccountsCreateRequest];

  @override
  final String wireName = r'AccountsCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(AccountsCreateRequestTypeEnum),
    );
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(String),
      );
    }
    if (object.openingBalance != null) {
      yield r'openingBalance';
      yield serializers.serialize(
        object.openingBalance,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountsCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountsCreateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'type':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AccountsCreateRequestTypeEnum),
          ) as AccountsCreateRequestTypeEnum;
          result.type = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'openingBalance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.openingBalance = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountsCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountsCreateRequestBuilder();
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

class AccountsCreateRequestTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cash')
  static const AccountsCreateRequestTypeEnum cash = _$accountsCreateRequestTypeEnum_cash;
  @BuiltValueEnumConst(wireName: r'bank')
  static const AccountsCreateRequestTypeEnum bank = _$accountsCreateRequestTypeEnum_bank;
  @BuiltValueEnumConst(wireName: r'savings')
  static const AccountsCreateRequestTypeEnum savings = _$accountsCreateRequestTypeEnum_savings;
  @BuiltValueEnumConst(wireName: r'credit_card')
  static const AccountsCreateRequestTypeEnum creditCard = _$accountsCreateRequestTypeEnum_creditCard;
  @BuiltValueEnumConst(wireName: r'e_wallet')
  static const AccountsCreateRequestTypeEnum eWallet = _$accountsCreateRequestTypeEnum_eWallet;

  static Serializer<AccountsCreateRequestTypeEnum> get serializer => _$accountsCreateRequestTypeEnumSerializer;

  const AccountsCreateRequestTypeEnum._(String name): super(name);

  static BuiltSet<AccountsCreateRequestTypeEnum> get values => _$accountsCreateRequestTypeEnumValues;
  static AccountsCreateRequestTypeEnum valueOf(String name) => _$accountsCreateRequestTypeEnumValueOf(name);
}

