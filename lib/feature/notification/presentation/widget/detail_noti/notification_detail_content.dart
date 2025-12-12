import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:html_unescape/html_unescape.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/utils/format_date_time.dart';

class NotificationDetailContent extends StatelessWidget {
  final String title;
  final String createdAt;
  final String message;

  NotificationDetailContent({
    super.key,
    required this.title,
    required this.createdAt,
    required this.message,
  });

  final _unescape = HtmlUnescape();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          formatFullDateTime(createdAt),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 6.h),
        Html(
          data: _unescape.convert(message),
          onLinkTap: (url, attributes, element) {
            if (url != null) {
              launchUrl(Uri.parse(url));
            }
          },
          style: _htmlStyle(context),
        ),
      ],
    );
  }

  Map<String, Style> _htmlStyle(BuildContext context) => {
    "body": Style(
      margin: Margins.zero,
      padding: HtmlPaddings.zero,
      fontSize: FontSize(15.sp),
      fontFamily:
      Theme.of(context).textTheme.bodyMedium?.fontFamily,
      color: Theme.of(context).textTheme.bodyMedium?.color,
    ),
    "p": Style(
      margin: Margins.zero,
      padding: HtmlPaddings.zero,
    ),
    "ul": Style(
      margin: Margins.zero,
      padding: HtmlPaddings.only(left: 16.w),
    ),
    "li": Style(
      margin: Margins.only(bottom: 4.h),
    ),
  };
}
