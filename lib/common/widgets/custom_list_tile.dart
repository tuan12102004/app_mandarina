import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final double? horizontalTitleGap;
  final double? verticalTitleGap;
  final Widget? leading;
  final Widget? title;
  final Widget? subtitle;
  final Widget? trailing;

  const CustomListTile({
    super.key,
    this.horizontalTitleGap,
    this.verticalTitleGap,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    Widget? titleSection;
    if (title != null && subtitle != null) {
      titleSection = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          title!,
          if (verticalTitleGap! > 0) SizedBox(height: verticalTitleGap),
          subtitle!,
        ],
      );
    } else {
      titleSection = title;
    }
    return ListTile(
      minVerticalPadding: 0,
      minTileHeight: 0,
      minLeadingWidth: 0,
      horizontalTitleGap: horizontalTitleGap,
      contentPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      dense: true,
      splashColor: Colors.transparent,
      leading: leading,
      title: titleSection,
      subtitle: (title != null && subtitle != null) ? null : subtitle,
      trailing: trailing,
    );
  }
}
