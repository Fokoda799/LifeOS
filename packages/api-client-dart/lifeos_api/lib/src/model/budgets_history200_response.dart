//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/budgets_history200_response_months_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'budgets_history200_response.g.dart';

/// BudgetsHistory200Response
///
/// Properties:
/// * [months] 
@BuiltValue()
abstract class BudgetsHistory200Response implements Built<BudgetsHistory200Response, BudgetsHistory200ResponseBuilder> {
  @BuiltValueField(wireName: r'months')
  BuiltList<BudgetsHistory200ResponseMonthsInner> get months;

  BudgetsHistory200Response._();

  factory BudgetsHistory200Response([void updates(BudgetsHistory200ResponseBuilder b)]) = _$BudgetsHistory200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BudgetsHistory200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BudgetsHistory200Response> get serializer => _$BudgetsHistory200ResponseSerializer();
}

class _$BudgetsHistory200ResponseSerializer implements PrimitiveSerializer<BudgetsHistory200Response> {
  @override
  final Iterable<Type> types = const [BudgetsHistory200Response, _$BudgetsHistory200Response];

  @override
  final String wireName = r'BudgetsHistory200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BudgetsHistory200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'months';
    yield serializers.serialize(
      object.months,
      specifiedType: const FullType(BuiltList, [FullType(BudgetsHistory200ResponseMonthsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BudgetsHistory200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BudgetsHistory200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'months':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BudgetsHistory200ResponseMonthsInner)]),
          ) as BuiltList<BudgetsHistory200ResponseMonthsInner>;
          result.months.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BudgetsHistory200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BudgetsHistory200ResponseBuilder();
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

