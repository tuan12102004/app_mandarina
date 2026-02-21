    import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
    import 'package:flutter/material.dart';
    import 'package:flutter_bloc/flutter_bloc.dart';
    import 'package:flutter_screenutil/flutter_screenutil.dart';

    import '../../../../../common/blocs/paginator/paginator_bloc.dart';
    import '../../../../../core/constants/app_colors.dart';
    import '../../../../../core/di/service_locator.dart';
    import '../../../../vocabulary/domain/entities/hanzi_entity.dart';
    import '../../../../vocabulary/domain/usecase/get_all_vocabulary_usecase.dart';

    class CommunityVocabList extends StatefulWidget {
      const CommunityVocabList({
        super.key,
        this.search,
        this.liushu,
        this.strokeMin,
        this.strokeMax,
        required this.selectedIds,
        required this.onSelect, this.onTap,
      });

      final String? search;
      final String? liushu;
      final int? strokeMin;
      final int? strokeMax;
      final Set<int> selectedIds;
      final void Function(HanziEntity id) onSelect;
      final void Function(HanziEntity)? onTap;


      @override
      State<CommunityVocabList> createState() => _CommunityVocabListState();
    }

    class _CommunityVocabListState extends State<CommunityVocabList> {
      late final PaginatorBloc<HanziEntity, GetAllVocabularyParams> bloc;
      late final ScrollController scrollCon;
      final limit = 10;

      @override
      void initState() {
        super.initState();

        bloc = sl<PaginatorBloc<HanziEntity, GetAllVocabularyParams>>()
          ..add(
            LoadInitial(
              usecase: sl<GetAllVocabularyUsecase>(),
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

      /// ✅ build param LUÔN dựa vào widget (single source of truth)
      GetAllVocabularyParams _buildParam() {
        return GetAllVocabularyParams(
          search: (widget.search != null && widget.search!.trim().isNotEmpty)
              ? widget.search!.trim()
              : null,
          liushuCategory: widget.liushu,
          strokeMin: widget.strokeMin,
          strokeMax: widget.strokeMax,
        );
      }

      void _loadMore() {
        if (bloc.state.isLoading) return;

        bloc.add(
          LoadMore(
            usecase: sl<GetAllVocabularyUsecase>(),
            limit: limit,
            param: _buildParam(),
          ),
        );
      }

      /// ✅ Refresh = reload THEO FILTER HIỆN TẠI
      Future<void> _onRefresh() async {
        bloc.add(
          LoadInitial(
            usecase: sl<GetAllVocabularyUsecase>(),
            limit: limit,
            param: _buildParam(),
          ),
        );
      }

      @override
      void didUpdateWidget(covariant CommunityVocabList oldWidget) {
        super.didUpdateWidget(oldWidget);

        if (oldWidget.search != widget.search ||
            oldWidget.liushu != widget.liushu ||
            oldWidget.strokeMin != widget.strokeMin ||
            oldWidget.strokeMax != widget.strokeMax) {
          bloc.add(
            LoadInitial(
              usecase: sl<GetAllVocabularyUsecase>(),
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

      @override
      Widget build(BuildContext context) {
        return BlocBuilder<PaginatorBloc<HanziEntity, GetAllVocabularyParams>,
            PaginatorState<HanziEntity>>(
          bloc: bloc,
          builder: (_, state) {
            /// ✅ First loading
            if (state.isLoading && state.items.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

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
                  /// ✅ EMPTY STATE (vẫn kéo refresh được)
                  if (state.items.isEmpty && !state.isLoading) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: const Center(
                        child: Text('Chưa có từ vựng này'),
                      ),
                    );
                  }

                  /// ✅ LOAD MORE INDICATOR
                  if (i == state.items.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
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
                        color: isSelected
                            ? Buttons.buttonsSecondaryFill
                            : Colors.white,
                        border: Border.all(
                          color: Miscellaneous.miscellaneousBadgesFill,
                          width: 0.5,
                        ),
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: VocabCardItem(
                        vocabItem: item,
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
