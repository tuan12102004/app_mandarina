import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/widgets/custom_cached_image.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';

class VocabCardItem extends StatelessWidget {
  final HanziEntity vocabItem;
  final VoidCallback? onTap;

  const VocabCardItem({
    super.key,
    required this.vocabItem,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: ValueKey(vocabItem.id),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          spacing: 20.w,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh
            SizedBox(
              width: 112.w,
              child: AspectRatio(
                aspectRatio: 1 / 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CustomCachedImage(
                    key: ValueKey(vocabItem.image), // ✅ reload khi URL đổi
                    imagePath: vocabItem.image ?? '',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Thông tin text
            Column(
              spacing: 8.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(children: [
                    TextSpan(
                        text: 'Bính âm: ',
                        style: Theme.of(context).textTheme.bodyMedium),
                    TextSpan(
                        text: vocabItem.pinyin ?? 'Chưa có',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600))
                  ]),
                ),
                Text.rich(
                  TextSpan(children: [
                    TextSpan(
                        text: 'Nghĩa tiếng Việt: ',
                        style: Theme.of(context).textTheme.bodyMedium),
                    TextSpan(
                        text: vocabItem.meaning ?? 'Chưa có',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600))
                  ]),
                ),
                Row(spacing: 20.w, children: [
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                          text: 'Bộ: ',
                          style: Theme.of(context).textTheme.bodyMedium),
                      TextSpan(
                          text: vocabItem.radical ?? 'Chưa có',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600))
                    ]),
                  ),
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                          text: 'Số nét: ',
                          style: Theme.of(context).textTheme.bodyMedium),
                      TextSpan(
                          text: vocabItem.strokeCount?.toString() ?? 'Chưa có',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600))
                    ]),
                  )
                ]),
                Text.rich(
                  TextSpan(children: [
                    TextSpan(
                        text: 'Lục thư: ',
                        style: Theme.of(context).textTheme.bodyMedium),
                    TextSpan(
                        text: vocabItem.liushuCategory ?? 'Chưa có',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontWeight: FontWeight.w600))
                  ]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
