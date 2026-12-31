//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'football_create_request.g.dart';

/// FootballCreateRequest
///
/// Properties:
/// * [date] 
/// * [kind] 
/// * [durationMinutes] 
/// * [intensity] 
/// * [distanceKm] 
/// * [notes] 
@BuiltValue()
abstract class FootballCreateRequest implements Built<FootballCreateRequest, FootballCreateRequestBuilder> {
  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'kind')
  FootballCreateRequestKindEnum get kind;
  // enum kindEnum {  team_training,  match,  solo,  other,  };

  @BuiltValueField(wireName: r'durationMinutes')
  int get durationMinutes;

  @BuiltValueField(wireName: r'intensity')
  int get intensity;

  @BuiltValueField(wireName: r'distanceKm')
  num? get distanceKm;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  FootballCreateRequest._();

  factory FootballCreateRequest([void updates(FootballCreateRequestBuilder b)]) = _$FootballCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FootballCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FootballCreateRequest> get serializer => _$FootballCreateRequestSerializer();
}

class _$FootballCreateRequestSerializer implements PrimitiveSerializer<FootballCreateRequest> {
  @override
  final Iterable<Type> types = const [FootballCreateRequest, _$FootballCreateRequest];

  @override
  final String wireName = r'FootballCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FootballCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(FootballCreateRequestKindEnum),
    );
    yield r'durationMinutes';
    yield serializers.serialize(
      object.durationMinutes,
      specifiedType: const FullType(int),
    );
    yield r'intensity';
    yield serializers.serialize(
      object.intensity,
      specifiedType: const FullType(int),
    );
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
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FootballCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FootballCreateRequestBuilder result,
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
            specifiedType: const FullType(FootballCreateRequestKindEnum),
          ) as FootballCreateRequestKindEnum;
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
            specifiedType: const FullType(String),
          ) as String;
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
  FootballCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FootballCreateRequestBuilder();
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

class FootballCreateRequestKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'team_training')
  static const FootballCreateRequestKindEnum teamTraining = _$footballCreateRequestKindEnum_teamTraining;
  @BuiltValueEnumConst(wireName: r'match')
  static const FootballCreateRequestKindEnum match = _$footballCreateRequestKindEnum_match;
  @BuiltValueEnumConst(wireName: r'solo')
  static const FootballCreateRequestKindEnum solo = _$footballCreateRequestKindEnum_solo;
  @BuiltValueEnumConst(wireName: r'other')
  static const FootballCreateRequestKindEnum other = _$footballCreateRequestKindEnum_other;

  static Serializer<FootballCreateRequestKindEnum> get serializer => _$footballCreateRequestKindEnumSerializer;

  const FootballCreateRequestKindEnum._(String name): super(name);

  static BuiltSet<FootballCreateRequestKindEnum> get values => _$footballCreateRequestKindEnumValues;
  static FootballCreateRequestKindEnum valueOf(String name) => _$footballCreateRequestKindEnumValueOf(name);
}

