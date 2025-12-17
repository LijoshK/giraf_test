import 'dart:developer';

import 'package:get/get.dart';
import '../services/JobListingServices.dart';
import 'package:table_calendar/table_calendar.dart';

class JobListingController extends GetxController {
  // Calendar state
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  
  // Technician state
  var technicians = [].obs;
  var selectedTechnicianId = Rx<int?>(null);
  var isLoadingTechnicians = false.obs;
  
  // Job listing state
  var jobListings = [].obs;
  var isLoadingJobs = false.obs;
  var currentPage = 1.obs;
  var pageCount = 20.obs;
  var searchText = ''.obs;
  
  // Getters
  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;
  
  @override
  void onInit() {
    super.onInit();
    _selectedDay = DateTime.now();
    fetchTechnicians();
    fetchJobSchedules();
  }
  
  // Calendar methods
  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
      update();
      fetchJobSchedules();
    }
  }
  
  void onPageChanged(DateTime focusedDay) {
    _focusedDay = focusedDay;
    update();
  }
  
  // Technician methods
  Future<void> fetchTechnicians() async {
    try {
      isLoadingTechnicians.value = true;
      var response = await JobListingServices.techniciansApi();
      log('techniciansApi-----------$response');
      if (response != null) {
        if (response is List) {
          technicians.value = response;
        }
        else if (response is Map && response.containsKey('data')) {
          technicians.value = response['data'] is List ? response['data'] : [];
        }
      }
    } catch (e) {
      print('Error fetching technicians: $e');
    } finally {
      isLoadingTechnicians.value = false;
    }
  }
  
  void selectTechnician(int? technicianId) {
    selectedTechnicianId.value = technicianId;
    currentPage.value = 1;
    fetchJobSchedules();
  }
  
  // Job listing methods
  Future<void> fetchJobSchedules() async {
    try {
      isLoadingJobs.value = true;
      jobListings.value = []; // Clear existing data to show loader
      String? startDate;
      String? endDate;
      
      if (_selectedDay != null) {
        // Format date as m/d/Y with zero-padding (e.g., 12/02/2025 or 01/05/2025)
        final month = _selectedDay!.month.toString().padLeft(2, '0');
        final day = _selectedDay!.day.toString().padLeft(2, '0');
        final year = _selectedDay!.year;
        startDate = '$month/$day/$year';
        log('startDate-----------$startDate');
        endDate = startDate; // Same date for start and end as per test data
      }
      
      var response = await JobListingServices.jobSchedulesApi(
        pagecount: pageCount.value,
        page: currentPage.value,
        jobNo: searchText.value.isNotEmpty ? searchText.value : null,
        jobOwnerId: selectedTechnicianId.value,
        startDate: startDate,
        endDate: endDate,
      );

      log('jobSchedulesApi-----------$response');
      if (response != null) {
        if (response is List) {
          jobListings.value = response;
        } else if (response is Map) {
          if (response.containsKey('data')) {
            jobListings.value = response['data']['jobs'] is List ? response['data']['jobs'] : [];
          } else {
            jobListings.value = [];
          }
        }
      }
    } catch (e) {
      print('Error fetching job schedules: $e');
      jobListings.value = [];
    } finally {
      isLoadingJobs.value = false;
    }
  }
  
  void updateSearchText(String text) {
    searchText.value = text;
    currentPage.value = 1;
    update();
    fetchJobSchedules();
  }
  
  void loadNextPage() {
    currentPage.value++;
    update();
    fetchJobSchedules();
  }
  
  void refreshJobs() {
    currentPage.value = 1;
    update();
    fetchJobSchedules();
  }
}
