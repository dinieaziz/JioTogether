import 'dart:convert';

SingpassUser singpassUserFromJson(String str) =>
    SingpassUser.fromJson(json.decode(str));

String singpassUserToJson(SingpassUser data) => json.encode(data.toJson());

class SingpassUser {
  Dob uinfin;
  Dob name;
  Hdbtype sex;
  Hdbtype race;
  Hdbtype nationality;
  Dob dob;
  Dob email;
  Mobileno mobileno;
  Regadd regadd;
  Hdbtype housingtype;
  Hdbtype hdbtype;

  SingpassUser({
    required this.uinfin,
    required this.name,
    required this.sex,
    required this.race,
    required this.nationality,
    required this.dob,
    required this.email,
    required this.mobileno,
    required this.regadd,
    required this.housingtype,
    required this.hdbtype,
  });

  factory SingpassUser.fromJson(Map<String, dynamic> json) => SingpassUser(
        uinfin: Dob.fromJson(json["uinfin"]),
        name: Dob.fromJson(json["name"]),
        sex: Hdbtype.fromJson(json["sex"]),
        race: Hdbtype.fromJson(json["race"]),
        nationality: Hdbtype.fromJson(json["nationality"]),
        dob: Dob.fromJson(json["dob"]),
        email: Dob.fromJson(json["email"]),
        mobileno: Mobileno.fromJson(json["mobileno"]),
        regadd: Regadd.fromJson(json["regadd"]),
        housingtype: Hdbtype.fromJson(json["housingtype"]),
        hdbtype: Hdbtype.fromJson(json["hdbtype"]),
      );

  Map<String, dynamic> toJson() => {
        "uinfin": uinfin.toJson(),
        "name": name.toJson(),
        "sex": sex.toJson(),
        "race": race.toJson(),
        "nationality": nationality.toJson(),
        "dob": dob.toJson(),
        "email": email.toJson(),
        "mobileno": mobileno.toJson(),
        "regadd": regadd.toJson(),
        "housingtype": housingtype.toJson(),
        "hdbtype": hdbtype.toJson(),
      };
}

class Dob {
  DateTime lastupdated;
  String source;
  String classification;
  String value;

  Dob({
    required this.lastupdated,
    required this.source,
    required this.classification,
    required this.value,
  });

  factory Dob.fromJson(Map<String, dynamic> json) => Dob(
        lastupdated: DateTime.parse(json["lastupdated"]),
        source: json["source"],
        classification: json["classification"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "lastupdated":
            "${lastupdated.year.toString().padLeft(4, '0')}-${lastupdated.month.toString().padLeft(2, '0')}-${lastupdated.day.toString().padLeft(2, '0')}",
        "source": source,
        "classification": classification,
        "value": value,
      };
}

class Hdbtype {
  DateTime lastupdated;
  String code;
  String source;
  String classification;
  String desc;

  Hdbtype({
    required this.lastupdated,
    required this.code,
    required this.source,
    required this.classification,
    required this.desc,
  });

  factory Hdbtype.fromJson(Map<String, dynamic> json) => Hdbtype(
        lastupdated: DateTime.parse(json["lastupdated"]),
        code: json["code"],
        source: json["source"],
        classification: json["classification"],
        desc: json["desc"],
      );

  Map<String, dynamic> toJson() => {
        "lastupdated":
            "${lastupdated.year.toString().padLeft(4, '0')}-${lastupdated.month.toString().padLeft(2, '0')}-${lastupdated.day.toString().padLeft(2, '0')}",
        "code": code,
        "source": source,
        "classification": classification,
        "desc": desc,
      };
}

class Mobileno {
  DateTime lastupdated;
  String source;
  String classification;
  Areacode areacode;
  Areacode prefix;
  Areacode nbr;

  Mobileno({
    required this.lastupdated,
    required this.source,
    required this.classification,
    required this.areacode,
    required this.prefix,
    required this.nbr,
  });

  factory Mobileno.fromJson(Map<String, dynamic> json) => Mobileno(
        lastupdated: DateTime.parse(json["lastupdated"]),
        source: json["source"],
        classification: json["classification"],
        areacode: Areacode.fromJson(json["areacode"]),
        prefix: Areacode.fromJson(json["prefix"]),
        nbr: Areacode.fromJson(json["nbr"]),
      );

  Map<String, dynamic> toJson() => {
        "lastupdated":
            "${lastupdated.year.toString().padLeft(4, '0')}-${lastupdated.month.toString().padLeft(2, '0')}-${lastupdated.day.toString().padLeft(2, '0')}",
        "source": source,
        "classification": classification,
        "areacode": areacode.toJson(),
        "prefix": prefix.toJson(),
        "nbr": nbr.toJson(),
      };
}

class Areacode {
  String value;

  Areacode({
    required this.value,
  });

  factory Areacode.fromJson(Map<String, dynamic> json) => Areacode(
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
      };
}

class Regadd {
  Country country;
  Areacode unit;
  Areacode street;
  DateTime lastupdated;
  Areacode block;
  String source;
  Areacode postal;
  String classification;
  Areacode floor;
  String type;
  Areacode building;

  Regadd({
    required this.country,
    required this.unit,
    required this.street,
    required this.lastupdated,
    required this.block,
    required this.source,
    required this.postal,
    required this.classification,
    required this.floor,
    required this.type,
    required this.building,
  });

  factory Regadd.fromJson(Map<String, dynamic> json) => Regadd(
        country: Country.fromJson(json["country"]),
        unit: Areacode.fromJson(json["unit"]),
        street: Areacode.fromJson(json["street"]),
        lastupdated: DateTime.parse(json["lastupdated"]),
        block: Areacode.fromJson(json["block"]),
        source: json["source"],
        postal: Areacode.fromJson(json["postal"]),
        classification: json["classification"],
        floor: Areacode.fromJson(json["floor"]),
        type: json["type"],
        building: Areacode.fromJson(json["building"]),
      );

  Map<String, dynamic> toJson() => {
        "country": country.toJson(),
        "unit": unit.toJson(),
        "street": street.toJson(),
        "lastupdated":
            "${lastupdated.year.toString().padLeft(4, '0')}-${lastupdated.month.toString().padLeft(2, '0')}-${lastupdated.day.toString().padLeft(2, '0')}",
        "block": block.toJson(),
        "source": source,
        "postal": postal.toJson(),
        "classification": classification,
        "floor": floor.toJson(),
        "type": type,
        "building": building.toJson(),
      };
}

class Country {
  String code;
  String desc;

  Country({
    required this.code,
    required this.desc,
  });

  factory Country.fromJson(Map<String, dynamic> json) => Country(
        code: json["code"],
        desc: json["desc"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "desc": desc,
      };
}
