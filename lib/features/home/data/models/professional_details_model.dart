class ProfessionalDetailsResponse {
  int? status;
  String? msg;
  ProfessionalDetailsData? data;

  ProfessionalDetailsResponse({this.status, this.msg, this.data});

  ProfessionalDetailsResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    msg = json['msg'];
    data = json['data'] != null
        ? ProfessionalDetailsData.fromJson(json['data'])
        : null;
  }
}

class ProfessionalDetailsData {
  int? id;
  String? name;
  String? email;
  String? countryCode;
  String? phone;
  int? countryId;
  int? cityId;
  String? role;
  int? professionId;
  String? registrationStatus;
  int? points;
  String? mainImage;
  String? fcm;
  num? averageRate;
  int? countRate;
  SimpleLocation? country;
  SimpleLocation? city;
  ProfessionalCompany? company;

  ProfessionalDetailsData({
    this.id,
    this.name,
    this.email,
    this.countryCode,
    this.phone,
    this.countryId,
    this.cityId,
    this.role,
    this.professionId,
    this.registrationStatus,
    this.points,
    this.mainImage,
    this.fcm,
    this.averageRate,
    this.countRate,
    this.country,
    this.city,
    this.company,
  });

  ProfessionalDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    countryCode = json['country_code'];
    phone = json['phone'];
    countryId = json['country_id'];
    cityId = json['city_id'];
    role = json['role'];
    professionId = json['profession_id'];
    registrationStatus = json['registration_status'];
    points = json['points'];
    mainImage = json['main_image'];
    fcm = json['fcm'];
    averageRate = json['average_rate'];
    countRate = json['count_rate'];
    country =
        json['country'] != null ? SimpleLocation.fromJson(json['country']) : null;
    city = json['city'] != null ? SimpleLocation.fromJson(json['city']) : null;
    company = json['company'] != null
        ? ProfessionalCompany.fromJson(json['company'])
        : null;
  }
}

class SimpleLocation {
  int? id;
  String? name;

  SimpleLocation({this.id, this.name});

  SimpleLocation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
}

class ProfessionalCompany {
  int? id;
  int? userId;
  String? name;
  String? websiteLink;
  String? description;
  String? email;
  String? phone;
  String? size;
  String? years;
  String? lat;
  String? long;
  List<CompanyMedia>? media;

  ProfessionalCompany({
    this.id,
    this.userId,
    this.name,
    this.websiteLink,
    this.description,
    this.email,
    this.phone,
    this.size,
    this.years,
    this.lat,
    this.long,
    this.media,
  });

  ProfessionalCompany.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    name = json['name'];
    websiteLink = json['website_link'];
    description = json['description'];
    email = json['email'];
    phone = json['phone'];
    size = json['size'];
    years = json['years'];
    lat = json['lat'];
    long = json['long'];
    if (json['media'] != null) {
      media = <CompanyMedia>[];
      for (final item in (json['media'] as List)) {
        media!.add(CompanyMedia.fromJson(item));
      }
    }
  }
}

class CompanyMedia {
  int? id;
  int? companyId;
  String? media;
  String? type; // photo | video

  CompanyMedia({this.id, this.companyId, this.media, this.type});

  CompanyMedia.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    media = json['media'];
    type = json['type'];
  }
}

