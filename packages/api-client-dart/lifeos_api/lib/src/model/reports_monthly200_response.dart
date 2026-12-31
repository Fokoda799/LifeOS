//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/reports_monthly200_response_months_inner.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reports_monthly200_response.g.dart';

/// ReportsMonthly200Response
///
/// Properties:
/// * [months] 
@BuiltValue()
abstract class ReportsMonthly200Response implements Built<ReportsMonthly200Response, ReportsMonthly200ResponseBuilder> {
  @BuiltValueField(wireName: r'months')
  BuiltList<ReportsMonthly200ResponseMonthsInner> get months;

  ReportsMonthly200Response._();

  factory ReportsMonthly200Response([void updates(ReportsMonthly200ResponseBuilder b)]) = _$ReportsMonthly200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ReportsMonthly200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ReportsMonthly200Response> get serializer => _$ReportsMonthly200ResponseSerializer();
}

class _$ReportsMonthly200ResponseSerializer implements PrimitiveSerializer<ReportsMonthly200Response> {
  @override
  final Iterable<Type> types = const [ReportsMonthly200Response, _$ReportsMonthly200Response];

  @override
  final String wireName = r'ReportsMonthly200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ReportsMonthly200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'months';
    yield serializers.serialize(
      object.months,
      specifiedType: const FullType(BuiltList, [FullType(ReportsMonthly200ResponseMonthsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ReportsMonthly200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ReportsMonthly200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'months':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ReportsMonthly200ResponseMonthsInner)]),
          ) as BuiltList<ReportsMonthly200ResponseMonthsInner>;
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
  ReportsMonthly200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ReportsMonthly200ResponseBuilder();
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

