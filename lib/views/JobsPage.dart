import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:shimmer/shimmer.dart';
import '../components/constants.dart';
import '../controller/jobListingController.dart';

class JobsPage extends StatefulWidget {
  const JobsPage({super.key});

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  final JobListingController controller = Get.put(JobListingController());
  final TextEditingController searchController = TextEditingController();
  CalendarFormat _calendarFormat = CalendarFormat.week;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  String _formatDisplayDate(DateTime date) {
    final weekdays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    final months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]} ${date.year}';
  }

  String _getDayName(DateTime date) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  String _formatTime(String timeString) {
    try {
      // Handle format like "18:29:00" and convert to "06:29 PM"
      final parts = timeString.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        final period = hour >= 12 ? 'PM' : 'AM';
        final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        return '${hour12.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
      }
    } catch (e) {
      // If parsing fails, return original string
    }
    return timeString;
  }

  Widget _buildShimmerJobCard() {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: textwhiteColor,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300, width: 1.5),
      ),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: Name and Date
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      height: 20,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 25),
                      height: 20,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 12),
              // Middle row: Job No, Type, Time
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      height: 16,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Bottom row: Location, Technician
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      height: 16,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(left: 10),
                      height: 16,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      height: 14,
                      width: 60,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  Container(
                    height: 30,
                    width: 70,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getJobCardBorderColor(int index, Map jobData) {
    // Check request parameters
    final painRequest = jobData['pain_request']?.toString() ?? '0';
    final reassignRequest = jobData['reassign_request']?.toString() ?? '0';
    final extensionRequest = jobData['extension_request']?.toString() ?? '0';
    
    // If all requests are "0", return black border
    if (painRequest == '0' && reassignRequest == '0' && extensionRequest == '0') {
      return textblackColor.withValues(alpha: .2);
    }
    
    // Determine color based on which request is active
    if (painRequest != '0') {
      return Colors.blue;
    } else if (reassignRequest != '0') {
      return Colors.orange;
    } else if (extensionRequest != '0') {
      return Colors.purple;
    }
    
    // Default fallback
    return textblackColor.withValues(alpha: .2);
  }

  IconData? _getJobStatusIcon(int index, Map jobData) {
    // Check request parameters
    final painRequest = jobData['pain_request']?.toString() ?? '0';
    final reassignRequest = jobData['reassign_request']?.toString() ?? '0';
    final extensionRequest = jobData['extension_request']?.toString() ?? '0';
    
    // If all requests are "0", return null (no icon)
    if (painRequest == '0' && reassignRequest == '0' && extensionRequest == '0') {
      return null;
    }
    
    // Determine icon based on which request is active
    if (painRequest != '0') {
      return Icons.info_outline;
    } else if (reassignRequest != '0') {
      return Icons.access_time;
    } else if (extensionRequest != '0') {
      return Icons.alarm;
    }
    
    // Default fallback
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          title: Text(
            'Jobs',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: Get.width / 22),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: textblackColor,
        ),
        body: Column(
          children: [
            // Search Bar with Filter
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              color: textwhiteColor,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
                        filled: true,
                        fillColor: const Color(0xFFF5F5DC), // Light beige
                      ),
                      onChanged: (value) {
                        setState(() {});
                        controller.updateSearchText(value);
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Calendar Section
            Container(
              color: textwhiteColor,
              // padding: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                children: [
                  GetBuilder<JobListingController>(
                    builder: (controller) => TableCalendar(
                      firstDay: DateTime.utc(2020, 1, 1),
                      lastDay: DateTime.utc(2030, 12, 31),
                      focusedDay: controller.focusedDay,
                      selectedDayPredicate: (day) {
                        return isSameDay(controller.selectedDay, day);
                      },
                      calendarFormat: _calendarFormat,
                      onFormatChanged: (format) {
                        setState(() {
                          _calendarFormat = format;
                        });
                      },
                      onDaySelected: controller.onDaySelected,
                      onPageChanged: controller.onPageChanged,

                      calendarStyle: CalendarStyle(
                        selectedDecoration: BoxDecoration(color: primaryColor, shape: BoxShape.circle),
                        todayDecoration: BoxDecoration(color: primaryColor.withOpacity(0.5), shape: BoxShape.circle),
                        markerDecoration: BoxDecoration(color: primaryColor, shape: BoxShape.circle),
                      ),
                      pageAnimationDuration: Duration(seconds: 1),
                      pageAnimationEnabled: true,
                      headerStyle: HeaderStyle(
                        formatButtonVisible: false,
                        titleCentered: true,
                        leftChevronIcon: Icon(Icons.chevron_left, color: textwhiteColor),
                        rightChevronIcon: Icon(Icons.chevron_right, color: textwhiteColor),
                        titleTextStyle: TextStyle(color: textwhiteColor, fontSize: 16, fontWeight: FontWeight.bold),
                        decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(20)),
                        headerMargin: EdgeInsets.only(bottom: 10),
                        formatButtonShowsNext: false,
                      ),
                      availableCalendarFormats: const {CalendarFormat.week: 'Week', CalendarFormat.month: 'Month'},
                      calendarBuilders: CalendarBuilders(defaultBuilder: (context, date, events) => null),
                    ),
                  ),
                  // Custom Calendar Icon Button positioned in header
                  Positioned(
                    top: 14,
                    right: 50,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _calendarFormat = _calendarFormat == CalendarFormat.week ? CalendarFormat.month : CalendarFormat.week;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: textwhiteColor, shape: BoxShape.circle),
                        child: Icon(_calendarFormat == CalendarFormat.week ? Icons.calendar_view_week : Icons.calendar_month, color: primaryColor, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Technician Tabs
            Container(
              height: 60,
              color: textwhiteColor,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Obx(() {
                // if (controller.isLoadingTechnicians.value) {
                //   return const Center(child: CircularProgressIndicator());
                // }

                // Access selectedTechnicianId to make this Obx reactive to its changes
                final selectedId = controller.selectedTechnicianId.value;

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.technicians.length + 1, // +1 for "All" tab
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      // "All" tab
                      final isSelected = selectedId == null;
                      return GestureDetector(
                        onTap: () => controller.selectTechnician(null),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(color: isSelected ? primaryColor : Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.home, color: isSelected ? textwhiteColor : textblackColor, size: 18),
                              const SizedBox(width: 6),
                              Text(
                                'All',
                                style: TextStyle(color: isSelected ? textwhiteColor : textblackColor, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final technician = controller.technicians[index - 1];
                    final technicianId = technician is Map ? (technician['id'] ?? technician['technician_id'] ?? index - 1) : index - 1;
                    final technicianName = technician is Map ? (technician['name'] ?? technician['technician_name'] ?? 'Technician ${index}') : 'Technician ${index}';
                    final isSelected = selectedId == technicianId;

                    return GestureDetector(
                      onTap: () => controller.selectTechnician(technicianId),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: isSelected ? primaryColor : Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: isSelected ? textwhiteColor : primaryColor.withOpacity(0.3),
                              child: Text(
                                technicianName.toString().isNotEmpty ? technicianName.toString()[0].toUpperCase() : 'T',
                                style: TextStyle(color: isSelected ? primaryColor : textblackColor, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              technicianName.toString(),
                              style: TextStyle(color: isSelected ? textwhiteColor : textblackColor, fontWeight: FontWeight.w600, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),

            const SizedBox(height: 8),

            // Job Listings
            Expanded(
              child: Obx(() {
                if (controller.isLoadingJobs.value) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: 5, // Show 5 shimmer cards
                    itemBuilder: (context, index) {
                      return _buildShimmerJobCard();
                    },
                  );
                }

                if (controller.jobListings.isEmpty) {
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height - 500),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.work_outline, size: 64, color: Colors.grey.shade400),
                            const SizedBox(height: 16),
                            Text('No jobs found', style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    controller.refreshJobs();
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: controller.jobListings.length,
                    itemBuilder: (context, index) {
                      final job = controller.jobListings[index];
                      final jobData = job is Map ? job : {};

                      final borderColor = _getJobCardBorderColor(index, jobData);
                      final statusIcon = _getJobStatusIcon(index, jobData);
                      final jobDate = jobData['date']?.toString() ?? jobData['scheduled_date']?.toString() ?? jobData['scheduled_at']?.toString() ?? '';
                      final formattedDate = jobDate.isNotEmpty ? jobDate.split(' ')[0] : _formatDate(controller.selectedDay ?? DateTime.now());
                      final jobTime = jobDate.contains(' ') ? jobDate.split(' ')[1] : (jobData['start_time'] != null ? _formatTime(jobData['start_time'].toString()) : '11.30 Am');
                      final ownerName = jobData['technician']?.toString() ?? jobData['technician_name']?.toString() ?? jobData['assigned_to']?.toString() ?? 'Ronald';
                      final location = jobData['location']?.toString() ?? jobData['address']?.toString() ?? 'Lamprel';
                      final technicianName = jobData['technician_name']?.toString() ?? jobData['assigned_technician']?.toString() ?? 'Davi';
                      final jobType = jobData['job_type']?.toString() ?? jobData['type']?.toString() ?? 'Installation';

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: textwhiteColor,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: borderColor, width: 1.5),
                        ),
                        child: Stack(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Top row: Name and Date
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        // flex: 1,
                                        child: Text(
                                          ownerName,
                                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: CupertinoColors.activeGreen),
                                        ),
                                      ),
                                      Expanded(
                                        // flex: 2,
                                        child: Container(
                                          padding: EdgeInsets.only(left: 25),
                                          child: Text(
                                            formattedDate,
                                            // textAlign: TextAlign.center,
                                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                          ),
                                        ),
                                      ),
                                      Spacer(),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  // Middle row: Job No, Type, Time
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Job No : ${jobData['job_no']?.toString() ?? ''}',
                                          textAlign: TextAlign.start,
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          jobType,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                        ),
                                      ),
                                      Expanded(
                                        child: Text(
                                          jobTime,
                                          textAlign: TextAlign.end,
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  // Bottom row: Location, Technician, Open button
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          location,
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          // color: Colors.yellow,
                                          padding: EdgeInsets.only(left: 10),
                                          child: Text(
                                            technicianName,
                                            textAlign: TextAlign.start,
                                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textblackColor),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Location',
                                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textblackColor),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {},
                                        child: const Text(
                                          'Open',
                                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Status icon in top right corner (only show if icon exists)
                            if (statusIcon != null)
                              Positioned(top: 8, right: 8, child: Icon(statusIcon, color: borderColor, size: 20)),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
