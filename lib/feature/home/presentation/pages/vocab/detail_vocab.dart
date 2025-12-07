  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:go_router/go_router.dart';
  import '../../../../../common/enums/snackbar_type.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
  import '../../../../../core/constants/app_colors.dart';
  import '../../../../vocabulary/domain/entities/hanzi_entity.dart';
  import '../../../../profile/domain/entities/profile_entity.dart';
  import '../../../../../common/widgets/custom_cached_image.dart';
  import '../../../../../core/core_module.dart';
  import '../../../../../common/widgets/custom_adaptive_button.dart';

  class DetailVocab extends StatelessWidget {
    final HanziEntity vocabItem;
    final ProfileEntity currentUser;

    const DetailVocab({
      super.key,
      required this.vocabItem,
      required this.currentUser,
    });

    @override
    Widget build(BuildContext context) {
      final bool isOwn = (vocabItem.createdBy ?? '').trim().toLowerCase() ==
          (currentUser.fullname ?? '').trim().toLowerCase();

      return UnfocusWidget(
        child: Scaffold(
          appBar: AppBar(title: const Text('Chi tiết từ vựng')),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 20.h,
              children: [
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24.r),
                    child: CustomCachedImage(
                      imagePath: vocabItem.image,
                      width: 314.w,
                      height: 317.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Bính âm
                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: 'Bính âm: ',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      WidgetSpan(
                        child: SizedBox(width: 12.w),
                      ),
                      TextSpan(
                        text: vocabItem.pinyin ?? 'Chưa có',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                // Lục thư
                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: 'Lục thu: ',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      WidgetSpan(
                        child: SizedBox(width: 12.w),
                      ),
                      TextSpan(
                        text: vocabItem.liushuCategory ?? 'Chưa có',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),              // Bộ + Số nét
                // Bộ + Số nét
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: 'Bộ: ',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                            WidgetSpan(child: SizedBox(width: 8.w)),
                            TextSpan(
                              text: vocabItem.radical ?? 'Chưa có',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: Theme.of(context).textTheme.titleMedium,
                          children: [
                            TextSpan(
                              text: 'Số nét: ',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                            WidgetSpan(child: SizedBox(width: 8.w)),
                            TextSpan(
                              text: vocabItem.strokeCount?.toString() ?? "Chưa có",
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ) ,
                // Nghĩa tiếng Việt
                RichText(
                  text: TextSpan(
                    style: Theme.of(context).textTheme.titleMedium,
                    children: [
                      TextSpan(
                        text: 'Nghĩa tiếng việt: ',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(fontWeight: FontWeight.w600),
                      ),
                      WidgetSpan(child: SizedBox(width: 8.w)),
                      TextSpan(
                        text: vocabItem.meaning ?? "Chưa có",
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          color: Texts.textsBrand
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              height: 50.h,
              onPressed: isOwn ? () {
                context.push('/home/detail-class/vocab', extra: vocabItem);
              } : () {
                showAppSnackbar(context,content: 'Không thể sửa của giáo viên khác',snackbarType: SnackbarType.error);
              },
              width: double.infinity,
              text: isOwn ? 'Chỉnh sửa từ vựng' : 'Không thể chỉnh sửa',
              backgroundColor: isOwn?  AppColors.buttonsPrimaryFill : Buttons.buttonsDisabledFill,
              textColor: isOwn ? Buttons.buttonsPrimaryLabel : Texts.textsTertiary,
              padding: EdgeInsets.symmetric(vertical: 14.h),
            ),
          ),
        ),
      );
    }
  }
