//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'accounts_update_request.g.dart';

/// AccountsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [type] 
/// * [openingBalance] 
/// * [archived] 
@BuiltValue()
abstract class AccountsUpdateRequest implements Built<AccountsUpdateRequest, AccountsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'type')
  AccountsUpdateRequestTypeEnum? get type;
  // enum typeEnum {  cash,  bank,  savings,  credit_card,  e_wallet,  };

  @BuiltValueField(wireName: r'openingBalance')
  String? get openingBalance;

  @BuiltValueField(wireName: r'archived')
  bool? get archived;

  AccountsUpdateRequest._();

  factory AccountsUpdateRequest([void updates(AccountsUpdateRequestBuilder b)]) = _$AccountsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountsUpdateRequest> get serializer => _$AccountsUpdateRequestSerializer();
}

class _$AccountsUpdateRequestSerializer implements PrimitiveSerializer<AccountsUpdateRequest> {
  @override
  final Iterable<Type> types = const [AccountsUpdateRequest, _$AccountsUpdateRequest];

  @override
  final String wireName = r'AccountsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.type != null) {
      yield r'type';
      yield serializers.serialize(
        object.type,
        specifiedType: const FullType(AccountsUpdateRequestTypeEnum),
      );
    }
    if (object.openingBalance != null) {
      yield r'openingBalance';
      yield serializers.serialize(
        object.openingBalance,
        specifiedType: const FullType(String),
      );
    }
    if (object.archived != null) {
      yield r'archived';
      yield serializers.serialize(
        object.archived,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AccountsUpdateRequestBuilder result,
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
            specifiedType: const FullType(AccountsUpdateRequestTypeEnum),
          ) as AccountsUpdateRequestTypeEnum;
          result.type = valueDes;
          break;
        case r'openingBalance':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.openingBalance = valueDes;
          break;
        case r'archived':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.archived = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountsUpdateRequestBuilder();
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

class AccountsUpdateRequestTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'cash')
  static const AccountsUpdateRequestTypeEnum cash = _$accountsUpdateRequestTypeEnum_cash;
  @BuiltValueEnumConst(wireName: r'bank')
  static const AccountsUpdateRequestTypeEnum bank = _$accountsUpdateRequestTypeEnum_bank;
  @BuiltValueEnumConst(wireName: r'savings')
  static const AccountsUpdateRequestTypeEnum savings = _$accountsUpdateRequestTypeEnum_savings;
  @BuiltValueEnumConst(wireName: r'credit_card')
  static const AccountsUpdateRequestTypeEnum creditCard = _$accountsUpdateRequestTypeEnum_creditCard;
  @BuiltValueEnumConst(wireName: r'e_wallet')
  static const AccountsUpdateRequestTypeEnum eWallet = _$accountsUpdateRequestTypeEnum_eWallet;

  static Serializer<AccountsUpdateRequestTypeEnum> get serializer => _$accountsUpdateRequestTypeEnumSerializer;

  const AccountsUpdateRequestTypeEnum._(String name): super(name);

  static BuiltSet<AccountsUpdateRequestTypeEnum> get values => _$accountsUpdateRequestTypeEnumValues;
  static AccountsUpdateRequestTypeEnum valueOf(String name) => _$accountsUpdateRequestTypeEnumValueOf(name);
}

