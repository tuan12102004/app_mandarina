import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../core/constants/app_colors.dart';
import '../enums/luc_thu.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({
    super.key,
    required this.onApply,
    this.initLiushu,
    this.initStrokeMin,
    this.initStrokeMax,
  });

  final void Function(
      String? liushu,
      int? strokeMin,
      int? strokeMax,
      ) onApply;

  final String? initLiushu;
  final int? initStrokeMin;
  final int? initStrokeMax;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  int? selectedStrokeIndex;
  HanCharacterType? selectedCharacterType;

  final List<String> strokeLabels = [
    '1 - 4 nét',
    '5 - 8 nét',
    '9 - 12 nét',
    '13 - 16 nét',
    '17+ nét',
  ];

  final List<List<int>> strokeRanges = [
    [1, 4],
    [5, 8],
    [9, 12],
    [13, 16],
    [17, 2000],
  ];

  @override
  void initState() {
    super.initState();

    /// restore stroke
    if (widget.initStrokeMin != null && widget.initStrokeMax != null) {
      selectedStrokeIndex = strokeRanges.indexWhere(
            (e) =>
        e[0] == widget.initStrokeMin &&
            e[1] == widget.initStrokeMax,
      );
      if (selectedStrokeIndex == -1) {
        selectedStrokeIndex = null;
      }
    }

    /// restore liushu
    if (widget.initLiushu != null) {
      selectedCharacterType = HanCharacterType.values.firstWhere(
            (e) => e.name == widget.initLiushu,
        orElse: () => HanCharacterType.values.first,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: Column(
        children: [
          /// ================= HEADER =================
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Bộ lọc',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge!
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: 32.w,
                    width: 32.w,
                    decoration: BoxDecoration(
                      color: AppColors.buttonsTertiaryFill,
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Icon(
                      Icons.close,
                      size: 20.sp,
                      color: AppColors.textsSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// ================= CONTENT =================
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// ===== STROKE =====
                  Text(
                    'Số nét',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8.h),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: strokeLabels.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 9.h,
                      crossAxisSpacing: 9.w,
                      childAspectRatio: 3.2,
                    ),
                    itemBuilder: (_, i) {
                      return FilterOptionItem(
                        text: strokeLabels[i],
                        selected: selectedStrokeIndex == i,
                        onTap: () {
                          setState(() {
                            selectedStrokeIndex =
                            selectedStrokeIndex == i ? null : i;
                          });
                        },
                      );
                    },
                  ),

                  SizedBox(height: 20.h),

                  /// ===== LIUSHU =====
                  Text(
                    'Lục thư',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8.h),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: HanCharacterType.values.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 9.h,
                      crossAxisSpacing: 9.w,
                      childAspectRatio: 3.2,
                    ),
                    itemBuilder: (_, i) {
                      final e = HanCharacterType.values[i];
                      return FilterOptionItem(
                        text: e.displayName,
                        selected: selectedCharacterType == e,
                        onTap: () {
                          setState(() {
                            selectedCharacterType =
                            selectedCharacterType == e ? null : e;
                          });
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          /// ================= ACTION =================
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.miscellaneousGeneralsBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomAdaptiveButton(
                    text: 'Đặt lại',
                    backgroundColor: Buttons.buttonsSecondaryFill,
                    textColor: Buttons.buttonsSecondaryLabel,
                    onPressed: () {
                      setState(() {
                        selectedStrokeIndex = null;
                        selectedCharacterType = null;
                      });
                      widget.onApply(null, null, null);
                      Navigator.pop(context);
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: CustomAdaptiveButton(
                    text: 'Áp dụng',
                    onPressed: () {
                      int? min;
                      int? max;

                      if (selectedStrokeIndex != null) {
                        min = strokeRanges[selectedStrokeIndex!][0];
                        max = strokeRanges[selectedStrokeIndex!][1];
                      }

                      widget.onApply(
                        selectedCharacterType?.name,
                        min,
                        max,
                      );

                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FilterOptionItem extends StatelessWidget {
  const FilterOptionItem({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24.r),
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.buttonsPrimaryFill
              : Backgrounds.backgroundsTertiary,
          borderRadius: BorderRadius.circular(40.r),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: selected ? Colors.white : AppColors.textsPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
