import 'package:app_madarin_3081_staff/feature/vocabulary/presentation/blocs/vocabulary_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/enums/snackbar_type.dart';
import '../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../common/widgets/custom_cached_image.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/core_module.dart';
import '../../../../profile/domain/entities/profile_entity.dart';

class DetailVocab extends StatefulWidget {
  final ProfileEntity currentUser;
  final int vocabId;

  const DetailVocab({
    super.key,
    required this.currentUser,
    required this.vocabId,
  });

  @override
  State<DetailVocab> createState() => _DetailVocabState();
}

class _DetailVocabState extends State<DetailVocab> {
  late final VocabularyBloc _vocabularyBloc;

  @override
  void initState() {
    super.initState();
    _vocabularyBloc = sl<VocabularyBloc>();
    _vocabularyBloc.add(
      VocabularyEvent.getDetailVocabulary(id: widget.vocabId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _vocabularyBloc,
      child: UnfocusWidget(
        child: WillPopScope(
          onWillPop: () async {
            final vocabItem = _vocabularyBloc.state.detailVocabulary;
            context.pop(vocabItem);
            return false;
          },
          child: Scaffold(
            appBar: AppBar(title: const Text('Chi tiết từ vựng')),
            body: BlocListener<VocabularyBloc, VocabularyState>(
              listener: (context, state) {
                if (state.success && state.detailVocabulary != null) {
                  Future.microtask(() {
                    if (!mounted) return;
                    context.pop(state.detailVocabulary);
                  });
                }
              },
              child: BlocBuilder<VocabularyBloc, VocabularyState>(
                builder: (context, state) {
                  // Loading indicator
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
          
                  // Nếu chưa có dữ liệu
                  final vocabItem = state.detailVocabulary;
                  if (vocabItem == null) {
                    return const Center(child: Text('Không có dữ liệu'));
                  }
                  // ✅ Khi state.detailVocabulary thay đổi, UI tự cập nhật
                  return SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                        SizedBox(height: 20.h),
                        _infoRow('Bính âm', vocabItem.pinyin),
                        _infoRow('Lục thư', vocabItem.liushuCategory),
                        _doubleInfoRow('Bộ', vocabItem.radical, 'Số nét',
                            vocabItem.strokeCount?.toString()),
                        _infoRow('Nghĩa tiếng Việt', vocabItem.meaning, highlight: true),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  );
                },
              ),
            ),
            bottomNavigationBar: BlocBuilder<VocabularyBloc, VocabularyState>(
              builder: (context, state) {
                final vocabItem = state.detailVocabulary;
                if (vocabItem == null) return const SizedBox.shrink();
          
                final isOwn = (vocabItem.createdBy ?? '').trim().toLowerCase() ==
                    (widget.currentUser.fullname ?? '').trim().toLowerCase();
          
                return SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: CustomAdaptiveButton(
                      height: 50.h,
                      onPressed: isOwn
                          ? () async {
                        final result = await context.push<bool>(
                          '/home/detail-class/vocab',
                          extra: vocabItem,
                        );
                        if (!mounted) return;
                        if (result == true) {
                          _vocabularyBloc.add(
                            VocabularyEvent.getDetailVocabulary(id: vocabItem.id!),
                          );
                        }
                      }
                          : () {
                        showAppSnackbar(
                          context,
                          content: 'Không thể sửa của giáo viên khác',
                          snackbarType: SnackbarType.error,
                        );
                      },
                      width: double.infinity,
                      text: isOwn ? 'Chỉnh sửa từ vựng' : 'Không thể chỉnh sửa',
                      backgroundColor: isOwn
                          ? AppColors.buttonsPrimaryFill
                          : Buttons.buttonsDisabledFill,
                      textColor: isOwn ? Buttons.buttonsPrimaryLabel : Texts.textsTertiary,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
  

  Widget _infoRow(String title, String? value, {bool highlight = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.titleMedium,
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(
              text: value ?? 'Chưa có',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: highlight ? Texts.textsBrand : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _doubleInfoRow(
      String leftTitle, String? leftValue, String rightTitle, String? rightValue) {
    return Row(
      children: [
        Expanded(child: _infoRow(leftTitle, leftValue)),
        Expanded(child: _infoRow(rightTitle, rightValue)),
      ],
    );
  }
}
