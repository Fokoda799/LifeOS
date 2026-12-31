//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:lifeos_api/src/model/date.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'football_list200_response_entries_inner.g.dart';

/// FootballList200ResponseEntriesInner
///
/// Properties:
/// * [id] 
/// * [date] 
/// * [kind] 
/// * [durationMinutes] 
/// * [intensity] 
/// * [distanceKm] 
/// * [notes] 
/// * [load] 
/// * [createdAt] 
@BuiltValue()
abstract class FootballList200ResponseEntriesInner implements Built<FootballList200ResponseEntriesInner, FootballList200ResponseEntriesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'date')
  Date get date;

  @BuiltValueField(wireName: r'kind')
  FootballList200ResponseEntriesInnerKindEnum get kind;
  // enum kindEnum {  team_training,  match,  solo,  other,  };

  @BuiltValueField(wireName: r'durationMinutes')
  int get durationMinutes;

  @BuiltValueField(wireName: r'intensity')
  int get intensity;

  @BuiltValueField(wireName: r'distanceKm')
  num? get distanceKm;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'load')
  int get load;

  @BuiltValueField(wireName: r'createdAt')
  DateTime get createdAt;

  FootballList200ResponseEntriesInner._();

  factory FootballList200ResponseEntriesInner([void updates(FootballList200ResponseEntriesInnerBuilder b)]) = _$FootballList200ResponseEntriesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FootballList200ResponseEntriesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FootballList200ResponseEntriesInner> get serializer => _$FootballList200ResponseEntriesInnerSerializer();
}

class _$FootballList200ResponseEntriesInnerSerializer implements PrimitiveSerializer<FootballList200ResponseEntriesInner> {
  @override
  final Iterable<Type> types = const [FootballList200ResponseEntriesInner, _$FootballList200ResponseEntriesInner];

  @override
  final String wireName = r'FootballList200ResponseEntriesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FootballList200ResponseEntriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'date';
    yield serializers.serialize(
      object.date,
      specifiedType: const FullType(Date),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(FootballList200ResponseEntriesInnerKindEnum),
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
    yield r'distanceKm';
    yield object.distanceKm == null ? null : serializers.serialize(
      object.distanceKm,
      specifiedType: const FullType.nullable(num),
    );
    yield r'notes';
    yield object.notes == null ? null : serializers.serialize(
      object.notes,
      specifiedType: const FullType.nullable(String),
    );
    yield r'load';
    yield serializers.serialize(
      object.load,
      specifiedType: const FullType(int),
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
    FootballList200ResponseEntriesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FootballList200ResponseEntriesInnerBuilder result,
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
            specifiedType: const FullType(FootballList200ResponseEntriesInnerKindEnum),
          ) as FootballList200ResponseEntriesInnerKindEnum;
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
        case r'load':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.load = valueDes;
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
  FootballList200ResponseEntriesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FootballList200ResponseEntriesInnerBuilder();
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

class FootballList200ResponseEntriesInnerKindEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'team_training')
  static const FootballList200ResponseEntriesInnerKindEnum teamTraining = _$footballList200ResponseEntriesInnerKindEnum_teamTraining;
  @BuiltValueEnumConst(wireName: r'match')
  static const FootballList200ResponseEntriesInnerKindEnum match = _$footballList200ResponseEntriesInnerKindEnum_match;
  @BuiltValueEnumConst(wireName: r'solo')
  static const FootballList200ResponseEntriesInnerKindEnum solo = _$footballList200ResponseEntriesInnerKindEnum_solo;
  @BuiltValueEnumConst(wireName: r'other')
  static const FootballList200ResponseEntriesInnerKindEnum other = _$footballList200ResponseEntriesInnerKindEnum_other;

  static Serializer<FootballList200ResponseEntriesInnerKindEnum> get serializer => _$footballList200ResponseEntriesInnerKindEnumSerializer;

  const FootballList200ResponseEntriesInnerKindEnum._(String name): super(name);

  static BuiltSet<FootballList200ResponseEntriesInnerKindEnum> get values => _$footballList200ResponseEntriesInnerKindEnumValues;
  static FootballList200ResponseEntriesInnerKindEnum valueOf(String name) => _$footballList200ResponseEntriesInnerKindEnumValueOf(name);
}

