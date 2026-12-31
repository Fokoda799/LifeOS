//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'football_update_request.g.dart';

/// FootballUpdateRequest
///
/// Properties:
/// * [date] 
/// * [kind] 
/// * [durationMinutes] 
/// * [intensity] 
/// * [distanceKm] 
/// * [notes] 
@BuiltValue()
abstract class FootballUpdateRequest implements Built<FootballUpdateRequest, FootballUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'date')
  Date? get date;

  @BuiltValueField(wireName: r'kind')
  FootballUpdateRequestKindEnum? get kind;
  // enum kindEnum {  team_training,  match,  solo,  other,  };

  @BuiltValueField(wireName: r'durationMinutes')
  int? get durationMinutes;

  @BuiltValueField(wireName: r'intensity')
  int? get intensity;

  @BuiltValueField(wireName: r'distanceKm')
  num? get distanceKm;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  FootballUpdateRequest._();

  factory FootballUpdateRequest([void updates(FootballUpdateRequestBuilder b)]) = _$FootballUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FootballUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FootballUpdateRequest> get serializer => _$FootballUpdateRequestSerializer();
}

class _$FootballUpdateRequestSerializer implements PrimitiveSerializer<FootballUpdateRequest> {
  @override
  final Iterable<Type> types = const [FootballUpdateRequest, _$FootballUpdateRequest];

  @override
  final String wireName = r'FootballUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FootballUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.date != null) {
      yield r'date';
      yield serializers.serialize(
        object.date,
        specifiedType: const FullType(Date),
      );
    }
    if (object.kind != null) {
      yield r'kind';
      yield serializers.serialize(
        object.kind,
        specifiedType: const FullType(FootballUpdateRequestKindEnum),
      );
    }
    if (object.durationMinutes != null) {
      yield r'durationMinutes';
      yield serializers.serialize(
        object.durationMinutes,
        specifiedType: const FullType(int),
      );
    }
    if (object.intensity != null) {
      yield r'intensity';
      yield serializers.serialize(
        object.intensity,
        specifiedType: const FullType(int),
      );
    }
    if (object.distanceKm != null) {
      yield r'distanceKm';
      yield serializers.serialize(
        object.distanceKm,
        specifiedType: const FullType.nullable(num),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FootballUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FootballUpdateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'date':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Date),
          ) as Date;
          result.date = valueDes;
          break;
        case r'kind':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FootballUpdateRequestKindEnum),
          ) as FootballUpdateRequestKindEnum;
          result.kind = valueDes;
          break;
        case r'durationMinutes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.durationMinutes = valueDes;
          break;
        case r'intensity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.intensity = valueDes;
          break;
        case r'distanceKm':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(num),
          ) as num?;
          if (valueDes == null) continue;
          result.distanceKm = valueDes;
          break;
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FootballUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FootballUpdateRequestBuilder();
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

class FootballUpdateRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'team_training')
  static const FootballUpdateRequestKindEnum teamTraining = _$footballUpdateRequestKindEnum_teamTraining;
  @BuiltValueEnumConst(wireName: r'match')
  static const FootballUpdateRequestKindEnum match = _$footballUpdateRequestKindEnum_match;
  @BuiltValueEnumConst(wireName: r'solo')
  static const FootballUpdateRequestKindEnum solo = _$footballUpdateRequestKindEnum_solo;
  @BuiltValueEnumConst(wireName: r'other')
  static const FootballUpdateRequestKindEnum other = _$footballUpdateRequestKindEnum_other;

  static Serializer<FootballUpdateRequestKindEnum> get serializer => _$footballUpdateRequestKindEnumSerializer;

  const FootballUpdateRequestKindEnum._(String name): super(name);

  static BuiltSet<FootballUpdateRequestKindEnum> get values => _$footballUpdateRequestKindEnumValues;
  static FootballUpdateRequestKindEnum valueOf(String name) => _$footballUpdateRequestKindEnumValueOf(name);
}

