import '../components/constants.dart';
import 'common_api_service.dart';

class JobListingServices {
  static const String _token = '512|y8zLIOXVUPMXFXfAemXhTfl0Rvc6rRpzCvVGuLuyeb5d2958';

  // Technician Listing Endpoint
  static Future<dynamic> techniciansApi() async {
    final data = await CommonApiService.getRequest('${api}list-technicians', bearerToken: _token);
    return data;
  }

  // Job Listing Endpoint (Job Schedules)
  static Future<dynamic> jobSchedulesApi({int? pagecount, int? page, String? jobNo, int? jobOwnerId, String? startDate, String? endDate}) async {
    String url = '${api}coordinator/job-schedules';

    // Build query parameters according to machine test data
    Map<String, String> queryParams = {};

    if (pagecount != null) {
      queryParams['pagecount'] = pagecount.toString();
    }
    if (page != null) {
      queryParams['page'] = page.toString();
    }
    if (jobNo != null && jobNo.isNotEmpty) {
      queryParams['job_no'] = jobNo;
    }
    if (jobOwnerId != null) {
      queryParams['job_owner_id'] = jobOwnerId.toString();
    }
    if (startDate != null && startDate.isNotEmpty) {
      queryParams['start_date'] = startDate;
    }
    if (endDate != null && endDate.isNotEmpty) {
      queryParams['end_date'] = endDate;
    }

    // Build URL with query parameters
    if (queryParams.isNotEmpty) {
      url += '?';
      url += queryParams.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}').join('&');
    }

    final data = await CommonApiService.getRequest(url, bearerToken: _token);
    return data;
  }
}
