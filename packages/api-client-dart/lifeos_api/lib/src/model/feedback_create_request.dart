//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'feedback_create_request.g.dart';

/// FeedbackCreateRequest
///
/// Properties:
/// * [category] 
/// * [message] 
/// * [page] 
@BuiltValue()
abstract class FeedbackCreateRequest implements Built<FeedbackCreateRequest, FeedbackCreateRequestBuilder> {
  @BuiltValueField(wireName: r'category')
  FeedbackCreateRequestCategoryEnum get category;
  // enum categoryEnum {  bug,  idea,  praise,  other,  };

  @BuiltValueField(wireName: r'message')
  String get message;

  @BuiltValueField(wireName: r'page')
  String? get page;

  FeedbackCreateRequest._();

  factory FeedbackCreateRequest([void updates(FeedbackCreateRequestBuilder b)]) = _$FeedbackCreateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FeedbackCreateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FeedbackCreateRequest> get serializer => _$FeedbackCreateRequestSerializer();
}

class _$FeedbackCreateRequestSerializer implements PrimitiveSerializer<FeedbackCreateRequest> {
  @override
  final Iterable<Type> types = const [FeedbackCreateRequest, _$FeedbackCreateRequest];

  @override
  final String wireName = r'FeedbackCreateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FeedbackCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'category';
    yield serializers.serialize(
      object.category,
      specifiedType: const FullType(FeedbackCreateRequestCategoryEnum),
    );
    yield r'message';
    yield serializers.serialize(
      object.message,
      specifiedType: const FullType(String),
    );
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FeedbackCreateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FeedbackCreateRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'category':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(FeedbackCreateRequestCategoryEnum),
          ) as FeedbackCreateRequestCategoryEnum;
          result.category = valueDes;
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.page = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FeedbackCreateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FeedbackCreateRequestBuilder();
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

class FeedbackCreateRequestCategoryEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'bug')
  static const FeedbackCreateRequestCategoryEnum bug = _$feedbackCreateRequestCategoryEnum_bug;
  @BuiltValueEnumConst(wireName: r'idea')
  static const FeedbackCreateRequestCategoryEnum idea = _$feedbackCreateRequestCategoryEnum_idea;
  @BuiltValueEnumConst(wireName: r'praise')
  static const FeedbackCreateRequestCategoryEnum praise = _$feedbackCreateRequestCategoryEnum_praise;
  @BuiltValueEnumConst(wireName: r'other')
  static const FeedbackCreateRequestCategoryEnum other = _$feedbackCreateRequestCategoryEnum_other;

  static Serializer<FeedbackCreateRequestCategoryEnum> get serializer => _$feedbackCreateRequestCategoryEnumSerializer;

  const FeedbackCreateRequestCategoryEnum._(String name): super(name);

  static BuiltSet<FeedbackCreateRequestCategoryEnum> get values => _$feedbackCreateRequestCategoryEnumValues;
  static FeedbackCreateRequestCategoryEnum valueOf(String name) => _$feedbackCreateRequestCategoryEnumValueOf(name);
}

