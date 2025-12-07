import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../../core/di/service_locator.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../../../../vocabulary/domain/usecase/get_all_vocabulary_my_teacher_usecase.dart';
import '../detail_class/vocab_card_item.dart';

class UserVocabList extends StatefulWidget {
  const UserVocabList({
    super.key,
    this.search,
    this.liushu,
    this.strokeMin,
    this.strokeMax,
    required this.selectedIds,
    required this.onSelect, this.onTap,
  });

  /// ✅ TẤT CẢ NULLABLE
  final String? search;
  final String? liushu;
  final int? strokeMin;
  final int? strokeMax;
  final Set<int> selectedIds;
  final void Function(HanziEntity)? onTap;
  final void Function(HanziEntity vocab) onSelect;

  @override
  State<UserVocabList> createState() => _UserVocabListState();
}

class _UserVocabListState extends State<UserVocabList> {
  late final PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams> bloc;
  late final ScrollController scrollCon;
  final limit = 10;

  @override
  void initState() {
    super.initState();

    bloc = sl<PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams>>()
      ..add(
        LoadInitial(
          usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
          limit: limit,
          param: _buildParam(),
        ),
      );

    scrollCon = ScrollController()
      ..addListener(() {
        if (scrollCon.position.pixels == scrollCon.position.maxScrollExtent) {
          _loadMore();
        }
      });
  }

  /// ✅ CHỈ GỬI PARAM KHI CÓ
  GetAllVocabularyMyTeacherParams _buildParam() {
    return GetAllVocabularyMyTeacherParams(
      search: widget.search?.isNotEmpty == true ? widget.search : null,
      liushuCategory: widget.liushu?.isNotEmpty == true ? widget.liushu : null,
      strokeMin: widget.strokeMin,
      strokeMax: widget.strokeMax,
    );
  }

  void _loadMore() {
    bloc.add(
      LoadMore(
        usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
        limit: limit,
        param: _buildParam(),
      ),
    );
  }

  /// ✅ RELOAD KHI FILTER / SEARCH ĐỔI
  @override
  void didUpdateWidget(covariant UserVocabList oldWidget) {
    super.didUpdateWidget(oldWidget);

    final isChanged = oldWidget.search != widget.search ||
        oldWidget.liushu != widget.liushu ||
        oldWidget.strokeMin != widget.strokeMin ||
        oldWidget.strokeMax != widget.strokeMax;

    if (isChanged) {
      bloc.add(
        LoadInitial(
          usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
          limit: limit,
          param: _buildParam(),
        ),
      );
    }
  }

  @override
  void dispose() {
    bloc.close();
    scrollCon.dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    bloc.add(
      LoadInitial(
        usecase: sl<GetAllVocabularyMyTeacherUsecase>(),
        limit: limit,
        param: _buildParam(),
      ),
    );
    await bloc.stream.firstWhere((state) => !state.isLoading);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
        PaginatorBloc<HanziEntity, GetAllVocabularyMyTeacherParams>,
        PaginatorState<HanziEntity>>(
      bloc: bloc,
      builder: (_, state) {
        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: ListView.separated(
            controller: scrollCon,
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: state.items.isEmpty
                ? 1
                : state.items.length + (state.isLoading ? 1 : 0),
            separatorBuilder: (_, __) => const SizedBox.shrink(),
            itemBuilder: (_, i) {
              /// ✅ LOADING FIRST
              if (state.isLoading && state.items.isEmpty) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: const Center(child: CircularProgressIndicator()),
                );
              }

              /// ✅ EMPTY STATE
              if (state.items.isEmpty) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: const Center(child: Text('Chưa có từ vựng này')),
                );
              }

              /// ✅ LOAD MORE
              if (i == state.items.length) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final item = state.items[i];
              final id = item.id;
              final isSelected = id != null && widget.selectedIds.contains(id);

              /// ✅ ITEM
              return GestureDetector(
                onTap: () {
                  widget.onSelect(item);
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
                  child: VocabCardItem(
                    vocabItem: state.items[i],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
