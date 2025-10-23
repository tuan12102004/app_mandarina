import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/luc_thu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class VocabCardItem extends StatelessWidget {
  final VocabEntity vocabItem;
  const VocabCardItem({super.key, required this.vocabItem});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        spacing: 20.w,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 112.w,
            child: AspectRatio(
              aspectRatio: 1 / 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  image: DecorationImage(
                      image: getImage(vocabItem.characterImageUrl??''),
                      fit: BoxFit.cover,
                      filterQuality: FilterQuality.high),
                ),
              ),
            ),
          ),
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
                      text: vocabItem.pinyin!,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600))
                ]),
              ),
              Text.rich(
                TextSpan(children: [
                  TextSpan(
                      text: 'Nghĩa tiếng việt: ',
                      style: Theme.of(context).textTheme.bodyMedium),
                  TextSpan(
                      text: vocabItem.meaning!,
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
                        text: vocabItem.radical!,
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
                        text: vocabItem.strokeCount!.toString(),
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
                      text: vocabItem.formationMethod!.displayName,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600))
                ]),
              )
            ],
          ),
        ],
      ),
    );
  }
}
