//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'models_activity.g.dart';

/// ModelsActivity
///
/// Properties:
/// * [createdAt] - Created at time
/// * [description] - Description of activity
/// * [duration] - Duration of activity in hours and minutes
/// * [endDate] - End date of activity in DD-MM-YYYY format
/// * [endTime] - End time of activity in 24-hour format
/// * [locationLine1] - Street address
/// * [locationLine2] - Unit number (if any)
/// * [locationName] - Name of location
/// * [locationPostal] - Postal code of location
/// * [media] - Images for the activity
/// * [name] - Name of activity
/// * [noParticipants] - Number of participants for the activity, must be zero or more
/// * [noVolunteers] - Number of volunteers for the activity, must be zero or more
/// * [objectId] 
/// * [organiserId] - ID of organiser
/// * [startDate] - Start date of activity in DD-MM-YYYY format
/// * [startTime] - Start time of activity in 24-hour format
/// * [tags] - Tags to categorise the activity
/// * [updatedAt] - Updated at time
@BuiltValue()
abstract class ModelsActivity implements Built<ModelsActivity, ModelsActivityBuilder> {
  /// Created at time
  @BuiltValueField(wireName: r'createdAt')
  String? get createdAt;

  /// Description of activity
  @BuiltValueField(wireName: r'description')
  String get description;

  /// Duration of activity in hours and minutes
  @BuiltValueField(wireName: r'duration')
  String get duration;

  /// End date of activity in DD-MM-YYYY format
  @BuiltValueField(wireName: r'endDate')
  String get endDate;

  /// End time of activity in 24-hour format
  @BuiltValueField(wireName: r'endTime')
  String get endTime;

  /// Street address
  @BuiltValueField(wireName: r'locationLine1')
  String get locationLine1;

  /// Unit number (if any)
  @BuiltValueField(wireName: r'locationLine2')
  String get locationLine2;

  /// Name of location
  @BuiltValueField(wireName: r'locationName')
  String get locationName;

  /// Postal code of location
  @BuiltValueField(wireName: r'locationPostal')
  String get locationPostal;

  /// Images for the activity
  @BuiltValueField(wireName: r'media')
  BuiltList<String>? get media;

  /// Name of activity
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Number of participants for the activity, must be zero or more
  @BuiltValueField(wireName: r'noParticipants')
  int get noParticipants;

  /// Number of volunteers for the activity, must be zero or more
  @BuiltValueField(wireName: r'noVolunteers')
  int get noVolunteers;

  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// ID of organiser
  @BuiltValueField(wireName: r'organiserId')
  String get organiserId;

  /// Start date of activity in DD-MM-YYYY format
  @BuiltValueField(wireName: r'startDate')
  String get startDate;

  /// Start time of activity in 24-hour format
  @BuiltValueField(wireName: r'startTime')
  String get startTime;

  /// Tags to categorise the activity
  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  /// Updated at time
  @BuiltValueField(wireName: r'updatedAt')
  String? get updatedAt;

  ModelsActivity._();

  factory ModelsActivity([void updates(ModelsActivityBuilder b)]) = _$ModelsActivity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ModelsActivityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ModelsActivity> get serializer => _$ModelsActivitySerializer();
}

class _$ModelsActivitySerializer implements PrimitiveSerializer<ModelsActivity> {
  @override
  final Iterable<Type> types = const [ModelsActivity, _$ModelsActivity];

  @override
  final String wireName = r'ModelsActivity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ModelsActivity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(String),
      );
    }
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'duration';
    yield serializers.serialize(
      object.duration,
      specifiedType: const FullType(String),
    );
    yield r'endDate';
    yield serializers.serialize(
      object.endDate,
      specifiedType: const FullType(String),
    );
    yield r'endTime';
    yield serializers.serialize(
      object.endTime,
      specifiedType: const FullType(String),
    );
    yield r'locationLine1';
    yield serializers.serialize(
      object.locationLine1,
      specifiedType: const FullType(String),
    );
    yield r'locationLine2';
    yield serializers.serialize(
      object.locationLine2,
      specifiedType: const FullType(String),
    );
    yield r'locationName';
    yield serializers.serialize(
      object.locationName,
      specifiedType: const FullType(String),
    );
    yield r'locationPostal';
    yield serializers.serialize(
      object.locationPostal,
      specifiedType: const FullType(String),
    );
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'noParticipants';
    yield serializers.serialize(
      object.noParticipants,
      specifiedType: const FullType(int),
    );
    yield r'noVolunteers';
    yield serializers.serialize(
      object.noVolunteers,
      specifiedType: const FullType(int),
    );
    if (object.objectId != null) {
      yield r'objectId';
      yield serializers.serialize(
        object.objectId,
        specifiedType: const FullType(String),
      );
    }
    yield r'organiserId';
    yield serializers.serialize(
      object.organiserId,
      specifiedType: const FullType(String),
    );
    yield r'startDate';
    yield serializers.serialize(
      object.startDate,
      specifiedType: const FullType(String),
    );
    yield r'startTime';
    yield serializers.serialize(
      object.startTime,
      specifiedType: const FullType(String),
    );
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ModelsActivity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ModelsActivityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'duration':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.duration = valueDes;
          break;
        case r'endDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endDate = valueDes;
          break;
        case r'endTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endTime = valueDes;
          break;
        case r'locationLine1':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationLine1 = valueDes;
          break;
        case r'locationLine2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationLine2 = valueDes;
          break;
        case r'locationName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationName = valueDes;
          break;
        case r'locationPostal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationPostal = valueDes;
          break;
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.media.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'noParticipants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.noParticipants = valueDes;
          break;
        case r'noVolunteers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.noVolunteers = valueDes;
          break;
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'organiserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.organiserId = valueDes;
          break;
        case r'startDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startDate = valueDes;
          break;
        case r'startTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startTime = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.tags.replace(valueDes);
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ModelsActivity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ModelsActivityBuilder();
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

