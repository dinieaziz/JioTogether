// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_activity.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsActivity extends ModelsActivity {
  @override
  final String? createdAt;
  @override
  final String description;
  @override
  final String duration;
  @override
  final String endDate;
  @override
  final String endTime;
  @override
  final String locationLine1;
  @override
  final String locationLine2;
  @override
  final String locationName;
  @override
  final String locationPostal;
  @override
  final BuiltList<String>? media;
  @override
  final String name;
  @override
  final int noParticipants;
  @override
  final int noVolunteers;
  @override
  final String? objectId;
  @override
  final String organiserId;
  @override
  final String startDate;
  @override
  final String startTime;
  @override
  final BuiltList<String>? tags;
  @override
  final String? updatedAt;

  factory _$ModelsActivity([void Function(ModelsActivityBuilder)? updates]) =>
      (new ModelsActivityBuilder()..update(updates))._build();

  _$ModelsActivity._(
      {this.createdAt,
      required this.description,
      required this.duration,
      required this.endDate,
      required this.endTime,
      required this.locationLine1,
      required this.locationLine2,
      required this.locationName,
      required this.locationPostal,
      this.media,
      required this.name,
      required this.noParticipants,
      required this.noVolunteers,
      this.objectId,
      required this.organiserId,
      required this.startDate,
      required this.startTime,
      this.tags,
      this.updatedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        description, r'ModelsActivity', 'description');
    BuiltValueNullFieldError.checkNotNull(
        duration, r'ModelsActivity', 'duration');
    BuiltValueNullFieldError.checkNotNull(
        endDate, r'ModelsActivity', 'endDate');
    BuiltValueNullFieldError.checkNotNull(
        endTime, r'ModelsActivity', 'endTime');
    BuiltValueNullFieldError.checkNotNull(
        locationLine1, r'ModelsActivity', 'locationLine1');
    BuiltValueNullFieldError.checkNotNull(
        locationLine2, r'ModelsActivity', 'locationLine2');
    BuiltValueNullFieldError.checkNotNull(
        locationName, r'ModelsActivity', 'locationName');
    BuiltValueNullFieldError.checkNotNull(
        locationPostal, r'ModelsActivity', 'locationPostal');
    BuiltValueNullFieldError.checkNotNull(name, r'ModelsActivity', 'name');
    BuiltValueNullFieldError.checkNotNull(
        noParticipants, r'ModelsActivity', 'noParticipants');
    BuiltValueNullFieldError.checkNotNull(
        noVolunteers, r'ModelsActivity', 'noVolunteers');
    BuiltValueNullFieldError.checkNotNull(
        organiserId, r'ModelsActivity', 'organiserId');
    BuiltValueNullFieldError.checkNotNull(
        startDate, r'ModelsActivity', 'startDate');
    BuiltValueNullFieldError.checkNotNull(
        startTime, r'ModelsActivity', 'startTime');
  }

  @override
  ModelsActivity rebuild(void Function(ModelsActivityBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsActivityBuilder toBuilder() =>
      new ModelsActivityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsActivity &&
        createdAt == other.createdAt &&
        description == other.description &&
        duration == other.duration &&
        endDate == other.endDate &&
        endTime == other.endTime &&
        locationLine1 == other.locationLine1 &&
        locationLine2 == other.locationLine2 &&
        locationName == other.locationName &&
        locationPostal == other.locationPostal &&
        media == other.media &&
        name == other.name &&
        noParticipants == other.noParticipants &&
        noVolunteers == other.noVolunteers &&
        objectId == other.objectId &&
        organiserId == other.organiserId &&
        startDate == other.startDate &&
        startTime == other.startTime &&
        tags == other.tags &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, duration.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, endTime.hashCode);
    _$hash = $jc(_$hash, locationLine1.hashCode);
    _$hash = $jc(_$hash, locationLine2.hashCode);
    _$hash = $jc(_$hash, locationName.hashCode);
    _$hash = $jc(_$hash, locationPostal.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, noParticipants.hashCode);
    _$hash = $jc(_$hash, noVolunteers.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, organiserId.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, startTime.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ModelsActivity')
          ..add('createdAt', createdAt)
          ..add('description', description)
          ..add('duration', duration)
          ..add('endDate', endDate)
          ..add('endTime', endTime)
          ..add('locationLine1', locationLine1)
          ..add('locationLine2', locationLine2)
          ..add('locationName', locationName)
          ..add('locationPostal', locationPostal)
          ..add('media', media)
          ..add('name', name)
          ..add('noParticipants', noParticipants)
          ..add('noVolunteers', noVolunteers)
          ..add('objectId', objectId)
          ..add('organiserId', organiserId)
          ..add('startDate', startDate)
          ..add('startTime', startTime)
          ..add('tags', tags)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ModelsActivityBuilder
    implements Builder<ModelsActivity, ModelsActivityBuilder> {
  _$ModelsActivity? _$v;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _duration;
  String? get duration => _$this._duration;
  set duration(String? duration) => _$this._duration = duration;

  String? _endDate;
  String? get endDate => _$this._endDate;
  set endDate(String? endDate) => _$this._endDate = endDate;

  String? _endTime;
  String? get endTime => _$this._endTime;
  set endTime(String? endTime) => _$this._endTime = endTime;

  String? _locationLine1;
  String? get locationLine1 => _$this._locationLine1;
  set locationLine1(String? locationLine1) =>
      _$this._locationLine1 = locationLine1;

  String? _locationLine2;
  String? get locationLine2 => _$this._locationLine2;
  set locationLine2(String? locationLine2) =>
      _$this._locationLine2 = locationLine2;

  String? _locationName;
  String? get locationName => _$this._locationName;
  set locationName(String? locationName) => _$this._locationName = locationName;

  String? _locationPostal;
  String? get locationPostal => _$this._locationPostal;
  set locationPostal(String? locationPostal) =>
      _$this._locationPostal = locationPostal;

  ListBuilder<String>? _media;
  ListBuilder<String> get media => _$this._media ??= new ListBuilder<String>();
  set media(ListBuilder<String>? media) => _$this._media = media;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _noParticipants;
  int? get noParticipants => _$this._noParticipants;
  set noParticipants(int? noParticipants) =>
      _$this._noParticipants = noParticipants;

  int? _noVolunteers;
  int? get noVolunteers => _$this._noVolunteers;
  set noVolunteers(int? noVolunteers) => _$this._noVolunteers = noVolunteers;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  String? _organiserId;
  String? get organiserId => _$this._organiserId;
  set organiserId(String? organiserId) => _$this._organiserId = organiserId;

  String? _startDate;
  String? get startDate => _$this._startDate;
  set startDate(String? startDate) => _$this._startDate = startDate;

  String? _startTime;
  String? get startTime => _$this._startTime;
  set startTime(String? startTime) => _$this._startTime = startTime;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= new ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ModelsActivityBuilder() {
    ModelsActivity._defaults(this);
  }

  ModelsActivityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _description = $v.description;
      _duration = $v.duration;
      _endDate = $v.endDate;
      _endTime = $v.endTime;
      _locationLine1 = $v.locationLine1;
      _locationLine2 = $v.locationLine2;
      _locationName = $v.locationName;
      _locationPostal = $v.locationPostal;
      _media = $v.media?.toBuilder();
      _name = $v.name;
      _noParticipants = $v.noParticipants;
      _noVolunteers = $v.noVolunteers;
      _objectId = $v.objectId;
      _organiserId = $v.organiserId;
      _startDate = $v.startDate;
      _startTime = $v.startTime;
      _tags = $v.tags?.toBuilder();
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelsActivity other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsActivity;
  }

  @override
  void update(void Function(ModelsActivityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsActivity build() => _build();

  _$ModelsActivity _build() {
    _$ModelsActivity _$result;
    try {
      _$result = _$v ??
          new _$ModelsActivity._(
            createdAt: createdAt,
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'ModelsActivity', 'description'),
            duration: BuiltValueNullFieldError.checkNotNull(
                duration, r'ModelsActivity', 'duration'),
            endDate: BuiltValueNullFieldError.checkNotNull(
                endDate, r'ModelsActivity', 'endDate'),
            endTime: BuiltValueNullFieldError.checkNotNull(
                endTime, r'ModelsActivity', 'endTime'),
            locationLine1: BuiltValueNullFieldError.checkNotNull(
                locationLine1, r'ModelsActivity', 'locationLine1'),
            locationLine2: BuiltValueNullFieldError.checkNotNull(
                locationLine2, r'ModelsActivity', 'locationLine2'),
            locationName: BuiltValueNullFieldError.checkNotNull(
                locationName, r'ModelsActivity', 'locationName'),
            locationPostal: BuiltValueNullFieldError.checkNotNull(
                locationPostal, r'ModelsActivity', 'locationPostal'),
            media: _media?.build(),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'ModelsActivity', 'name'),
            noParticipants: BuiltValueNullFieldError.checkNotNull(
                noParticipants, r'ModelsActivity', 'noParticipants'),
            noVolunteers: BuiltValueNullFieldError.checkNotNull(
                noVolunteers, r'ModelsActivity', 'noVolunteers'),
            objectId: objectId,
            organiserId: BuiltValueNullFieldError.checkNotNull(
                organiserId, r'ModelsActivity', 'organiserId'),
            startDate: BuiltValueNullFieldError.checkNotNull(
                startDate, r'ModelsActivity', 'startDate'),
            startTime: BuiltValueNullFieldError.checkNotNull(
                startTime, r'ModelsActivity', 'startTime'),
            tags: _tags?.build(),
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'media';
        _media?.build();

        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ModelsActivity', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
