import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:rental_app/utils/app_colors.dart';

class CalendarDialog extends StatefulWidget {
  final List<DateTime> initialSelectedDates;

  const CalendarDialog({super.key, required this.initialSelectedDates});

  @override
  State<CalendarDialog> createState() => _CalendarDialogState();
}

class _CalendarDialogState extends State<CalendarDialog> {
  late List<DateTime> selectedDates;

  @override
  void initState() {
    super.initState();
    selectedDates = widget.initialSelectedDates;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(13),
      ),
      backgroundColor: kWhiteColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(10)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              rowHeight: getHeight(44),
              focusedDay: selectedDates.isNotEmpty
                  ? selectedDates.last
                  : DateTime.now(),
              calendarFormat: CalendarFormat.month,
              availableCalendarFormats: const {CalendarFormat.month: 'Month'},
              selectedDayPredicate: (day) {
                return selectedDates
                    .any((selected) => isSameDay(selected, day));
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  if (selectedDates.contains(selectedDay)) {
                    selectedDates.remove(selectedDay);
                  } else {
                    selectedDates.add(selectedDay);
                  }
                });
              },
              headerStyle: HeaderStyle(
                leftChevronPadding: EdgeInsets.zero,
                leftChevronMargin: EdgeInsets.zero,
                leftChevronIcon: const SizedBox.shrink(),
                rightChevronMargin: EdgeInsets.zero,
                rightChevronPadding: EdgeInsets.zero,
                rightChevronIcon: Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      color: kBlackShadeColor,
                      size: 18.sp,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: kBlackShadeColor,
                      size: 18.sp,
                    )
                  ],
                ),
                formatButtonVisible: false,
                titleCentered: false,
                titleTextStyle: GoogleFonts.inter(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackColor,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackShade4Color.withOpacity(0.3),
                ),
                weekendStyle: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackShade4Color.withOpacity(0.3),
                ),
              ),
              calendarStyle: CalendarStyle(
                cellMargin: EdgeInsets.zero,
                todayDecoration: const BoxDecoration(
                  color: kLightPurpleColor,
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: kBlackColor,
                ),
                weekendTextStyle: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: kBlackColor,
                ),
                selectedTextStyle: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: kPrimaryColor,
                ),
                todayTextStyle: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: kPrimaryColor,
                ),
                isTodayHighlighted: false,
                selectedDecoration: const BoxDecoration(
                  color: kLightPurpleColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SingleDateCalendarDialog extends StatefulWidget {
  final DateTime initialSelectedDate;
  final ValueChanged<DateTime> onDateSelected; // Add a callback

  const SingleDateCalendarDialog({
    super.key,
    required this.initialSelectedDate,
    required this.onDateSelected, // Add a callback
  });

  @override
  State<SingleDateCalendarDialog> createState() =>
      _SingleDateCalendarDialogState();
}

class _SingleDateCalendarDialogState extends State<SingleDateCalendarDialog> {
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialSelectedDate;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(13),
      ),
      backgroundColor: kWhiteColor,
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(16), vertical: getHeight(10)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              rowHeight: getHeight(44),
              focusedDay: selectedDate,
              calendarFormat: CalendarFormat.month,
              availableCalendarFormats: const {CalendarFormat.month: 'Month'},
              selectedDayPredicate: (day) {
                return isSameDay(selectedDate, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  selectedDate = selectedDay;
                });
                widget.onDateSelected(selectedDate); // Pass the date back
                Navigator.pop(context); // Close the dialog
              },
              headerStyle: HeaderStyle(
                leftChevronPadding: EdgeInsets.zero,
                leftChevronMargin: EdgeInsets.zero,
                leftChevronIcon: const SizedBox.shrink(),
                rightChevronMargin: EdgeInsets.zero,
                rightChevronPadding: EdgeInsets.zero,
                rightChevronIcon: Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios,
                      color: kBlackShadeColor,
                      size: 18.sp,
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: kBlackShadeColor,
                      size: 18.sp,
                    )
                  ],
                ),
                formatButtonVisible: false,
                titleCentered: false,
                titleTextStyle: GoogleFonts.inter(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackColor,
                ),
              ),
              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackShade4Color.withOpacity(0.3),
                ),
                weekendStyle: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: kBlackShade4Color.withOpacity(0.3),
                ),
              ),
              calendarStyle: CalendarStyle(
                cellMargin: EdgeInsets.zero,
                todayDecoration: const BoxDecoration(
                  color: kLightPurpleColor,
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: kBlackColor,
                ),
                weekendTextStyle: GoogleFonts.inter(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w400,
                  color: kBlackColor,
                ),
                selectedTextStyle: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: kPrimaryColor,
                ),
                todayTextStyle: GoogleFonts.inter(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                  color: kPrimaryColor,
                ),
                isTodayHighlighted: false,
                selectedDecoration: const BoxDecoration(
                  color: kLightPurpleColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
