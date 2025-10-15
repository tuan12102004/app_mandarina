import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppbarSearch extends StatelessWidget
    implements PreferredSizeWidget {
  final bool automaticallyImplyLeading;
  final bool automaticallyImplyTrailing;
  final bool hideSearchBar;
  final TextEditingController? textController;
  final String title;
  final String? hintText;
  final List<Widget>? actions;
  final bool? hasData;
  final IconData? actionIcon;
  final VoidCallback? onTrailingTap;
  final VoidCallback? onSearchBarTap;
  final ValueChanged<String>? onSearchBarChanged;
  final ValueChanged<String>? onSearchBarSubmitted;

  const CustomAppbarSearch({
    super.key,
    required this.automaticallyImplyLeading,
    this.automaticallyImplyTrailing = false,
    required this.hideSearchBar,
    required this.title,
    this.textController,
    this.hintText,
    this.hasData = false,
    this.actions,
    this.onTrailingTap,
    this.onSearchBarTap,
    this.onSearchBarChanged,
    this.onSearchBarSubmitted,
    this.actionIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
       mainAxisSize: MainAxisSize.min,
      children: [
        // * Appbar
        CustomAppbar(
          title: Text(
            title,
            style: Theme.of(context).appBarTheme.titleTextStyle
          ),
          leading: automaticallyImplyLeading
              ? CustomAdaptiveTapEffect(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Icon(getAdaptiveBackIcon(context),
                      size: 22.sp, color: Miscellaneous.miscellaneousNavBarsIconFill),
                )
              : null,
          actions: actions ?? (automaticallyImplyTrailing
              ? [
                  CustomAdaptiveTapEffect(
                    onPressed: onTrailingTap != null ? onTrailingTap! : () {},
                    child: Icon(actionIcon ?? Icons.more_vert,
                        size: 22.sp,
                        color: Miscellaneous.miscellaneousNavBarsIconFill),
                  )
                ]
              : []),
        ),

        // * Search
        if (!hideSearchBar) Padding(
                padding: EdgeInsets.only(
                    left: 16.w, right: 16.w, top: 1.h, bottom: 15.h),
                child: CustomSearchBar(
                  controller: textController,
                  onChanged: onSearchBarChanged,
                  onSubmitted: onSearchBarSubmitted,
                  onTap: onSearchBarTap,
                  hintText: hintText,
                ),
              ) else SizedBox.shrink(),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight.h);
}
