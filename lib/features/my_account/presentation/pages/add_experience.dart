import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:therapist/core/common/widgets/common_button.dart';
import 'package:therapist/core/constants/texts_constants.dart';
import 'package:therapist/core/extentions/context_extensions.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';
import 'package:therapist/core/styles/app_colors.dart';
import 'package:therapist/core/styles/app_text_styles.dart'; // For date formatting

class AddExperienceScreen extends StatefulWidget {
  const AddExperienceScreen({super.key});

  @override
  _AddExperienceScreenState createState() => _AddExperienceScreenState();
  static const path = '/addExperience';
}

class _AddExperienceScreenState extends State<AddExperienceScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _title;
  String? _employmentType;
  String? _companyName;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isCurrentlyWorking = false;

  // Sample Employment Types (Replace with your actual data)
  final List<String> _employmentTypes = [
    'Choose Employment Type',
    'Full-time',
    'Part-time',
    'Contract',
    'Internship',
    'Freelance',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTexts.addExperience,style:AppTextStyles.nunito16w800.black10,),
        backgroundColor: AppColors.whiteLightColour,
      ),
      body: SingleChildScrollView(
        // For scrollability if content overflows
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: 20.h,
              ),
              Text(
                "Title*",
                style: AppTextStyles.nunito16w600.black10,
              ),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Ex: Retail Sales Manager',
                  // Always visible hint
                  border: UnderlineInputBorder(),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackDarkColour),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackDarkColour),
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior
                      .never, // Prevent label from floating
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
                onSaved: (value) => _title = value,
              ),
              SizedBox(height: 16.h),
              Text(
                "Employment type",
                style: AppTextStyles.nunito16w600.black10,
              ),
              SizedBox(height: 10.h),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  hintText: 'Select Employment Type', // Always visible hint
                  border: UnderlineInputBorder(), // Underline only
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        color: Colors.grey), // Optional: Customize color
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(
                        color: AppColors
                            .blackDarkColour), // Optional: Customize focus color
                  ),
                ),
                value: _employmentType,
                items: _employmentTypes
                    .map((type) => DropdownMenuItem<String>(
                          value: type,
                          child: Text(type),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _employmentType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Please select an employment type';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h),
              Text(
                "Company name*",
                style: AppTextStyles.nunito16w600.black10,
              ),
              SizedBox(height: 10.h),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Ex; UX-ProdX',
                  // Always visible hint
                  border: UnderlineInputBorder(),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackDarkColour),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.blackDarkColour),
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior
                      .never, // Prevent label from floating
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a Company name';
                  }
                  return null;
                },
                onSaved: (value) => _title = value,
              ),
              SizedBox(height: 16.h),
              Text(
                "Start Date*",
                style: AppTextStyles.nunito16w600.black10,
              ),
              SizedBox(height: 10.h),
              _buildDateField('Start Date*', _startDate, (pickedDate) {
                setState(() {
                  _startDate = pickedDate;
                });
              }),
              SizedBox(height: 16.h),
              Text(
                "End Date*",
                style: AppTextStyles.nunito16w600.black10,
              ),
              SizedBox(height: 10.h),
              _buildDateField(
                'End Date*',
                _endDate,
                (pickedDate) {
                  setState(() {
                    _endDate = pickedDate;
                  });
                },
                // Only show End Date field if NOT currently working
                enabled: !_isCurrentlyWorking,
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Checkbox(
                    value: _isCurrentlyWorking,
                    onChanged: (value) {
                      setState(() {
                        _isCurrentlyWorking = value!;
                        // Clear end date if checked
                        if (_isCurrentlyWorking) {
                          _endDate = null;
                        }
                      });
                    },
                  ),
                  Text('I am currently working in this role'),
                ],
              ),
              SizedBox(height: 32.h),

              CommonButton(
                buttonText: AppTexts.verify,
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    // Process the data (e.g., save to database)
                    if (kDebugMode) {
                      print('Title: $_title');
                      print('Employment Type: $_employmentType');
                      print('Company Name: $_companyName');
                      print('Start Date: $_startDate');
                      print('End Date: $_endDate');
                      print('Currently Working: $_isCurrentlyWorking');
                    }
                  }
                }, textStyle: AppTextStyles.nunito14w800.white1,
                buttonWidth: context.width  ,
                backgroundColor: AppColors.primary5Colour,
              ),
              SizedBox(height: 32.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateField(
      String label, DateTime? date, Function(DateTime?) onDatePicked,
      {bool enabled = true}) {
    return InkWell(
      onTap: enabled
          ? () async {
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: date ?? DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (picked != null && picked != date) {
                onDatePicked(picked);
              }
            }
          : null,
      child: InputDecorator(
        decoration: InputDecoration(
          hintText: 'Select Date',
          border: UnderlineInputBorder(), // Underline only
          enabledBorder: UnderlineInputBorder(
            borderSide:
                BorderSide(color: Colors.grey), // Optional: Customize color
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: AppColors
                    .blackDarkColour), // Optional: Customize focus color
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(date != null
                ? DateFormat('dd-MM-yyyy').format(date)
                : 'Select Date'),
            Icon(Icons.calendar_today),
          ],
        ),
      ),
    );
  }
}
