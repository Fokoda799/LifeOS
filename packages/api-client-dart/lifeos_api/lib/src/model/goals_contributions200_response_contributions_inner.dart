//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'goals_contributions200_response_contributions_inner.g.dart';

/// GoalsContributions200ResponseContributionsInner
///
/// Properties:
/// * [id] 
/// * [goalId] 
/// * [kind] 
/// * [amount] 
/// * [date] 
/// * [note] 
/// * [createdAt] 
@BuiltValue()
abstract class GoalsContributions200ResponseContributionsInner implements Built<GoalsContributions200ResponseContributionsInner, GoalsContributions200ResponseContributionsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'goalId')
  String get goalId;

  @BuiltValueField(wireName: r'kind')
  GoalsContributions200ResponseContributionsInnerKindEnum get kind;
  // enum kindEnum {  deposit,  withdrawal,  };

  @BuiltValueField(wireName: r'amount')
  String get amount;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'note')
  String? get note;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  GoalsContributions200ResponseContributionsInner._();

  factory GoalsContributions200ResponseContributionsInner([void updates(GoalsContributions200ResponseContributionsInnerBuilder b)]) = _$GoalsContributions200ResponseContributionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GoalsContributions200ResponseContributionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GoalsContributions200ResponseContributionsInner> get serializer => _$GoalsContributions200ResponseContributionsInnerSerializer();
}

class _$GoalsContributions200ResponseContributionsInnerSerializer implements PrimitiveSerializer<GoalsContributions200ResponseContributionsInner> {
  @override
  final Iterable<Type> types = const [GoalsContributions200ResponseContributionsInner, _$GoalsContributions200ResponseContributionsInner];

  @override
  final String wireName = r'GoalsContributions200ResponseContributionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GoalsContributions200ResponseContributionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'goalId';
    yield serializers.serialize(
      object.goalId,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(GoalsContributions200ResponseContributionsInnerKindEnum),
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
    yield r'note';
    yield object.note == null ? null : serializers.serialize(
      object.note,
      specifiedType: const FullType.nullable(String),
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
    GoalsContributions200ResponseContributionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GoalsContributions200ResponseContributionsInnerBuilder result,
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
        case r'goalId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.goalId = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(GoalsContributions200ResponseContributionsInnerKindEnum),
          ) as GoalsContributions200ResponseContributionsInnerKindEnum;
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
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.note = valueDes;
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
  GoalsContributions200ResponseContributionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GoalsContributions200ResponseContributionsInnerBuilder();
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

class GoalsContributions200ResponseContributionsInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'deposit')
  static const GoalsContributions200ResponseContributionsInnerKindEnum deposit = _$goalsContributions200ResponseContributionsInnerKindEnum_deposit;
  @BuiltValueEnumConst(wireName: r'withdrawal')
  static const GoalsContributions200ResponseContributionsInnerKindEnum withdrawal = _$goalsContributions200ResponseContributionsInnerKindEnum_withdrawal;

  static Serializer<GoalsContributions200ResponseContributionsInnerKindEnum> get serializer => _$goalsContributions200ResponseContributionsInnerKindEnumSerializer;

  const GoalsContributions200ResponseContributionsInnerKindEnum._(String name): super(name);

  static BuiltSet<GoalsContributions200ResponseContributionsInnerKindEnum> get values => _$goalsContributions200ResponseContributionsInnerKindEnumValues;
  static GoalsContributions200ResponseContributionsInnerKindEnum valueOf(String name) => _$goalsContributions200ResponseContributionsInnerKindEnumValueOf(name);
}

