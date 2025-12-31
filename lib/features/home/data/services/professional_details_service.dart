import 'package:arestro/core/utils/helpers/dio_helper.dart';
import 'package:arestro/features/home/data/models/professional_details_model.dart';

class ProfessionalDetailsService {
  Future<ProfessionalDetailsResponse> getProfessionalDetails({
    required int professionalId,
  }) async {
    final response = await DioHelper.getData(
      url: '/api/app/easyleads/home/professional-details',
      params: {'professional_id': professionalId},
    );

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      throw Exception('Unexpected response type');
    }

    final parsed = ProfessionalDetailsResponse.fromJson(data);
    if (parsed.status != 200) {
      throw Exception(parsed.msg ?? 'Failed to load professional details');
    }
    return parsed;
  }
}

