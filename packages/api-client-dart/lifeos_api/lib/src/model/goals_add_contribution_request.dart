//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_add_contribution_request.g.dart';

/// GoalsAddContributionRequest
///
/// Properties:
/// * [kind] 
/// * [amount] 
/// * [date] 
/// * [note] 
@BuiltValue()
abstract class GoalsAddContributionRequest implements Built<GoalsAddContributionRequest, GoalsAddContributionRequestBuilder> {
  @BuiltValueField(wireName: r'kind')
  GoalsAddContributionRequestKindEnum get kind;
  // enum kindEnum {  deposit,  withdrawal,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'note')
  String? get note;

  GoalsAddContributionRequest._();

  factory GoalsAddContributionRequest([void updates(GoalsAddContributionRequestBuilder b)]) = _$GoalsAddContributionRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsAddContributionRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsAddContributionRequest> get serializer => _$GoalsAddContributionRequestSerializer();
}

class _$GoalsAddContributionRequestSerializer implements PrimitiveSerializer<GoalsAddContributionRequest> {
  @override
  final Iterable<Type> types = const [GoalsAddContributionRequest, _$GoalsAddContributionRequest];

  @override
  final String wireName = r'GoalsAddContributionRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsAddContributionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(GoalsAddContributionRequestKindEnum),
    );
    yield r'amount';
    yield serializers.serialize(
      object.amount,
      specifiedType: const FullType(String),
    );
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    if (object.note != null) {
      yield r'note';
      yield serializers.serialize(
        object.note,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GoalsAddContributionRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsAddContributionRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GoalsAddContributionRequestKindEnum),
          ) as GoalsAddContributionRequestKindEnum;
          result.kind = valueDes;
          break;
        case r'amount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.amount = valueDes;
          break;
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'note':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.note = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GoalsAddContributionRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsAddContributionRequestBuilder();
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

class GoalsAddContributionRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'deposit')
  static const GoalsAddContributionRequestKindEnum deposit = _$goalsAddContributionRequestKindEnum_deposit;
  @BuiltValueEnumConst(wireName: r'withdrawal')
  static const GoalsAddContributionRequestKindEnum withdrawal = _$goalsAddContributionRequestKindEnum_withdrawal;

  static Serializer<GoalsAddContributionRequestKindEnum> get serializer => _$goalsAddContributionRequestKindEnumSerializer;

  const GoalsAddContributionRequestKindEnum._(String name): super(name);

  static BuiltSet<GoalsAddContributionRequestKindEnum> get values => _$goalsAddContributionRequestKindEnumValues;
  static GoalsAddContributionRequestKindEnum valueOf(String name) => _$goalsAddContributionRequestKindEnumValueOf(name);
}

