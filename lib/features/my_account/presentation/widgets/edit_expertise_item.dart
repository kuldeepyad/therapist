import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:therapist/core/extentions/text_style_extentions.dart';

import '../../../../core/styles/app_text_styles.dart';
import '../../../master/domain/entities/expertise_entity.dart';

class EditExpertiseItem extends StatefulWidget {
  const EditExpertiseItem({
    super.key,
    required this.expertise,
    required this.isSelected,
    required this.onSelected,
  });

  final ExpertiseEntity expertise;
  final bool isSelected;
  final ValueChanged<bool> onSelected;

  @override
  State<EditExpertiseItem> createState() => _EditExpertiseItemState();
}

class _EditExpertiseItemState extends State<EditExpertiseItem> {
  late bool selected;

  @override
  void initState() {
    super.initState();
    selected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 5.h),
            child: Text(
              widget.expertise.name,
              style: AppTextStyles.nunito14w400.primary9,
            ),
          ),
          Spacer(),
          Checkbox(
            value: selected,
            onChanged: (bool? value) {
              setState(() {
                selected = value!;
              });
              widget.onSelected(value!);
            },
          ),
        ],
      ),
    );
  }
}

