import 'package:arestro/core/utils/customs/api_constants.dart';
import 'package:arestro/core/utils/customs/colors.dart';
import 'package:arestro/core/utils/customs/styles.dart';
import 'package:arestro/features/home/data/models/professional_details_model.dart';
import 'package:arestro/features/home/data/services/professional_details_service.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProfessionalProfileView extends StatelessWidget {
  const ProfessionalProfileView({
    super.key,
    required this.professionalId,
  });

  static const String rn = '/professional-profile';

  final int professionalId;

  String _resolveUrl(String? urlOrPath) {
    final value = (urlOrPath ?? '').trim();
    if (value.isEmpty) return '';
    if (value.startsWith('http://') || value.startsWith('https://')) return value;
    return '${ApiConstants.baseUrl}/${value.replaceFirst(RegExp(r'^/+'), '')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professional Profile'),
      ),
      body: FutureBuilder<ProfessionalDetailsResponse>(
        future: ProfessionalDetailsService()
            .getProfessionalDetails(professionalId: professionalId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  snapshot.error.toString(),
                  textAlign: TextAlign.center,
                  style: Styles.head14w500.copyWith(color: Colors.red),
                ),
              ),
            );
          }

          final ProfessionalDetailsData? data = snapshot.data?.data;
          if (data == null) {
            return const Center(child: Text('No data'));
          }

          final company = data.company;
          final companyMedia = company?.media ?? const <CompanyMedia>[];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.green, width: 2),
                    ),
                    child: CircleAvatar(
                      radius: 54,
                      backgroundColor: Colors.grey.shade200,
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: _resolveUrl(data.mainImage),
                          width: 108,
                          height: 108,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) => const Icon(
                            Icons.person,
                            size: 48,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    data.name ?? '-',
                    style: Styles.head18w800.copyWith(color: AppColors.black),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 6),
                Center(
                  child: Text(
                    data.email ?? '-',
                    style: Styles.head12w600
                        .copyWith(color: AppColors.halfBlack.withOpacity(0.7)),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 16),

                _InfoRow(label: 'Phone', value: '${data.countryCode ?? ''} ${data.phone ?? ''}'.trim()),
                _InfoRow(label: 'Country', value: data.country?.name ?? '-'),
                _InfoRow(label: 'City', value: data.city?.name ?? '-'),
                _InfoRow(label: 'Registration', value: data.registrationStatus ?? '-'),
                _InfoRow(label: 'Points', value: (data.points ?? 0).toString()),
                _InfoRow(label: 'Rating', value: '${data.averageRate ?? '-'} (${data.countRate ?? 0})'),

                const SizedBox(height: 20),
                Text(
                  'Company',
                  style: Styles.head16w600.copyWith(color: AppColors.black),
                ),
                const SizedBox(height: 10),
                _InfoRow(label: 'Name', value: company?.name ?? '-'),
                _InfoRow(label: 'Website', value: company?.websiteLink ?? '-'),
                _InfoRow(label: 'Description', value: company?.description ?? '-'),
                _InfoRow(label: 'Email', value: company?.email ?? '-'),
                _InfoRow(label: 'Phone', value: company?.phone ?? '-'),
                _InfoRow(label: 'Size', value: company?.size ?? '-'),
                _InfoRow(label: 'Years', value: company?.years ?? '-'),

                if (companyMedia.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(
                    'Company media',
                    style: Styles.head16w600.copyWith(color: AppColors.black),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 110,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: companyMedia.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final item = companyMedia[index];
                        final resolved = _resolveUrl(item.media);
                        final isVideo = (item.type ?? '').toLowerCase() == 'video';
                        if (isVideo) {
                          return Container(
                            width: 160,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.black12,
                            ),
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                const Icon(Icons.play_circle_fill, size: 28),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    resolved.isEmpty ? 'Video' : resolved,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Styles.head10w500
                                        .copyWith(color: AppColors.black),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CachedNetworkImage(
                            imageUrl: resolved,
                            width: 160,
                            height: 110,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: Colors.black12,
                              width: 160,
                              height: 110,
                            ),
                            errorWidget: (context, url, error) => Container(
                              width: 160,
                              height: 110,
                              color: Colors.black12,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Styles.head12w600.copyWith(color: AppColors.black),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value.isEmpty ? '-' : value,
              style: Styles.head12w600
                  .copyWith(color: AppColors.halfBlack.withOpacity(0.8)),
            ),
          ),
        ],
      ),
    );
  }
}

