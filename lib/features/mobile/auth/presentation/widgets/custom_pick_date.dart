import 'package:decor_app/core/functions/form_validators.dart';
import 'package:decor_app/core/utils/app_color.dart';
import 'package:decor_app/core/widget/adaptive_input_field.dart';
import 'package:flutter/material.dart';

class CustomPickDateWidget extends StatefulWidget {
  const CustomPickDateWidget({
    super.key,
    required this.dateOfBirthController,
  });

  final TextEditingController dateOfBirthController;

  @override
  State<CustomPickDateWidget> createState() => _CustomPickDateWidgetState();
}

class _CustomPickDateWidgetState extends State<CustomPickDateWidget> {


   String _formatDate(DateTime date) {
  return "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
}

  @override
  Widget build(BuildContext context) {
    return AdaptiveInputField(
      validate: FormValidators.validateRequired,
      hintText: "DD / MM /YYYY",
      controller: widget.dateOfBirthController,
      context: context,
      readOnly: true,
      onTap: () async {
        final DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime(2000),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: AppColor.primaryColor, // لون التحديد والسنة
                  onPrimary: Colors.white, // لون النص فوق الزر الأساسي
                  onSurface: Colors.black87, // لون النص العام
                  surface: Colors.white, // لون خلفية الـ dialog
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColor.primaryColor,
                  ),
                ),
                dialogTheme: DialogThemeData(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              child: child!,
            );
          },
        );
    
        if (pickedDate != null) {
          widget.dateOfBirthController.text = _formatDate(pickedDate);
        }
      },
    );
  }
}