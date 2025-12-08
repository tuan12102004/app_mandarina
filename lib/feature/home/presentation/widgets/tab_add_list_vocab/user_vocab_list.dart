import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../../../../vocabulary/domain/usecase/get_all_vocabulary_my_teacher_usecase.dart';
import '../detail_class/vocab_card_item.dart';

class UserVocabList extends StatelessWidget {
  const UserVocabList({
    super.key,
    this.search,
    this.liushu,
    this.strokeMin,
    this.strokeMax,
    required this.selectedIds,
    required this.onSelect,
    this.onTap,
  });

  final String? search;
  final String? liushu;
  final int? strokeMin;
  final int? strokeMax;
  final Set<int> selectedIds;
  final void Function(HanziEntity)? onTap;
  final void Function(HanziEntity vocab) onSelect;

  GetAllVocabularyMyTeacherParams _buildParam() {
    return GetAllVocabularyMyTeacherParams(
      search: search?.isNotEmpty == true ? search : null,
      liushuCategory: liushu?.isNotEmpty == true ? liushu : null,
      strokeMin: strokeMin,
      strokeMax: strokeMax,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams>>();

    return BlocBuilder<PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams>, PaginatorState<HanziEntity>>(
      bloc: bloc,
      builder: (_, state) {
        if (state.isLoading && state.items.isEmpty) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state.items.isEmpty) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: const Center(child: Text('Chưa có từ vựng')),
          );
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            if (!state.isLoadMore &&
                !state.isLastPage &&
                scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent) {
              bloc.add(
                LoadMore(
                  usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
                  limit: 10,
                  param: _buildParam(),
                ),
              );
            }
            return false;
          },
          child: RefreshIndicator(
            onRefresh: () async {
              bloc.add(
                LoadInitial(
                  usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
                  limit: 10,
                  param: _buildParam(),
                ),
              );
              await bloc.stream.firstWhere((s) => !s.isLoading);
            },
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: state.items.length + (state.isLastPage ? 0 : 1),
              separatorBuilder: (_, __) => const SizedBox.shrink(),
              itemBuilder: (_, i) {
                if (i == state.items.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                final item = state.items[i];
                final id = item.id;
                final isSelected = id != null && selectedIds.contains(id);

                return GestureDetector(
                  onTap: () {
                    onSelect(item);
                    if (onTap != null) onTap!(item);
                  },
                  child: Container(
                    margin: EdgeInsets.only(
                      right: 16.w,
                      left: 16.w,
                      top: 16.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Buttons.buttonsSecondaryFill : Colors.white,
                      border: Border.all(
                        color: Miscellaneous.miscellaneousBadgesFill,
                        width: 0.5,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: VocabCardItem(vocabItem: item),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
