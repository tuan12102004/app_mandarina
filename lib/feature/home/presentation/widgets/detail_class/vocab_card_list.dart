import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/detail_class/vocab_card_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class VocabCardList extends StatelessWidget {
  final List<VocabEntity> vocabs;
  final VoidCallback onAddVocab;
  final Function(VocabEntity lesson, int index) onVocabTapped;
  const VocabCardList(
      {super.key,
      required this.vocabs,
      required this.onAddVocab,
      required this.onVocabTapped});

  @override
  Widget build(BuildContext context) {
    return vocabs.isEmpty
        ? buildBtnAdd(context)
        : Column(
            spacing: 16,
            children: [
              buildBtnAdd(context),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: vocabs.length,
                itemBuilder: (context, index) {
                  final vocab = vocabs[index];
                  return CustomAdaptiveTapEffect(
                    onPressed: () {
                      onVocabTapped(vocab, index);
                    },
                    child: Card(
                      margin: EdgeInsets.zero,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          side: BorderSide(
                              width: .5.w, color: Buttons.buttonsPrimaryFill),
                          borderRadius: BorderRadius.circular(12.r)),
                      child: VocabCardItem(vocabItem: vocab),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 16.h),
              ),
            ],
          );
  }

  Widget buildBtnAdd(BuildContext context) {
    return CustomAdaptiveTapEffect(
        onPressed: onAddVocab,
        text: "Thêm từ vựng",
        preffixWidget: Icon(Icons.add, color: Buttons.buttonsPlainLabel));
  }
}
