//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'accounts_list200_response_accounts_inner.g.dart';

/// AccountsList200ResponseAccountsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [type] 
/// * [currency] 
/// * [openingBalance] 
/// * [balance] 
/// * [archivedAt] 
/// * [createdAt] 
@BuiltValue()
abstract class AccountsList200ResponseAccountsInner implements Built<AccountsList200ResponseAccountsInner, AccountsList200ResponseAccountsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'type')
  AccountsList200ResponseAccountsInnerTypeEnum get type;
  // enum typeEnum {  cash,  bank,  savings,  credit_card,  e_wallet,  };

  @BuiltValueField(wireName: r'currency')
  String get currency;

  @BuiltValueField(wireName: r'openingBalance')
  String get openingBalance;

  @BuiltValueField(wireName: r'balance')
  String get balance;

  @BuiltValueField(wireName: r'archivedAt')
  DateTime? get archivedAt;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  AccountsList200ResponseAccountsInner._();

  factory AccountsList200ResponseAccountsInner([void updates(AccountsList200ResponseAccountsInnerBuilder b)]) = _$AccountsList200ResponseAccountsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountsList200ResponseAccountsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountsList200ResponseAccountsInner> get serializer => _$AccountsList200ResponseAccountsInnerSerializer();
}

class _$AccountsList200ResponseAccountsInnerSerializer implements PrimitiveSerializer<AccountsList200ResponseAccountsInner> {
  @override
  final Iterable<Type> types = const [AccountsList200ResponseAccountsInner, _$AccountsList200ResponseAccountsInner];

  @override
  final String wireName = r'AccountsList200ResponseAccountsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountsList200ResponseAccountsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'type';
    yield serializers.serialize(
      object.type,
      specifiedType: const FullType(AccountsList200ResponseAccountsInnerTypeEnum),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'openingBalance';
    yield serializers.serialize(
      object.openingBalance,
      specifiedType: const FullType(String),
    );
    yield r'balance';
    yield serializers.serialize(
      object.balance,
      specifiedType: const FullType(String),
    );
    yield r'archivedAt';
    yield object.archivedAt == null ? null : serializers.serialize(
      object.archivedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'createdAt';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountsList200ResponseAccountsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountsList200ResponseAccountsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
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
            specifiedType: const FullType(AccountsList200ResponseAccountsInnerTypeEnum),
          ) as AccountsList200ResponseAccountsInnerTypeEnum;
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
        case r'balance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.balance = valueDes;
          break;
        case r'archivedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.archivedAt = valueDes;
          break;
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.createdAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountsList200ResponseAccountsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountsList200ResponseAccountsInnerBuilder();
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

class AccountsList200ResponseAccountsInnerTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cash')
  static const AccountsList200ResponseAccountsInnerTypeEnum cash = _$accountsList200ResponseAccountsInnerTypeEnum_cash;
  @BuiltValueEnumConst(wireName: r'bank')
  static const AccountsList200ResponseAccountsInnerTypeEnum bank = _$accountsList200ResponseAccountsInnerTypeEnum_bank;
  @BuiltValueEnumConst(wireName: r'savings')
  static const AccountsList200ResponseAccountsInnerTypeEnum savings = _$accountsList200ResponseAccountsInnerTypeEnum_savings;
  @BuiltValueEnumConst(wireName: r'credit_card')
  static const AccountsList200ResponseAccountsInnerTypeEnum creditCard = _$accountsList200ResponseAccountsInnerTypeEnum_creditCard;
  @BuiltValueEnumConst(wireName: r'e_wallet')
  static const AccountsList200ResponseAccountsInnerTypeEnum eWallet = _$accountsList200ResponseAccountsInnerTypeEnum_eWallet;

  static Serializer<AccountsList200ResponseAccountsInnerTypeEnum> get serializer => _$accountsList200ResponseAccountsInnerTypeEnumSerializer;

  const AccountsList200ResponseAccountsInnerTypeEnum._(String name): super(name);

  static BuiltSet<AccountsList200ResponseAccountsInnerTypeEnum> get values => _$accountsList200ResponseAccountsInnerTypeEnumValues;
  static AccountsList200ResponseAccountsInnerTypeEnum valueOf(String name) => _$accountsList200ResponseAccountsInnerTypeEnumValueOf(name);
}

