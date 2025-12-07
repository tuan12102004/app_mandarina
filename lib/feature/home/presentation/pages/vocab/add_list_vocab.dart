import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/tab_add_list_vocab/custom_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/widgets/custom_adaptive_button.dart';
import '../../../../../common/widgets/custom_appbar.dart';
import '../../../../../common/widgets/custom_ok_cancel_dialog.dart';
import '../../../../../common/widgets/custom_search_bar.dart';
import '../../../../../common/widgets/unfocus_widget.dart';
import '../../../../../core/constants/app_colors.dart';
import '../../../../vocabulary/domain/entities/hanzi_entity.dart';
import '../../widgets/tab_add_list_vocab/community_vocab_list.dart';
import '../../widgets/tab_add_list_vocab/filter_bottom_sheet.dart';
import '../../widgets/tab_add_list_vocab/filter_button.dart';
import '../../widgets/tab_add_list_vocab/user_vocab_list.dart';

class AddListVocabPage extends StatefulWidget {
  const AddListVocabPage({super.key, required this.initialVocabs});
  final List<HanziEntity> initialVocabs;

  @override
  State<AddListVocabPage> createState() => _AddListVocabPageState();
}

class _AddListVocabPageState extends State<AddListVocabPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final TextEditingController _searchCtrl;

  String? _search;
  String? _liushu;
  int? _strokeMin;
  int? _strokeMax;

  /// ✅ STATE DUY NHẤT
  final Map<int, HanziEntity> _selectedVocabs = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchCtrl = TextEditingController();
    for (final vocab in widget.initialVocabs) {
      if (vocab.id != null) {
        _selectedVocabs[vocab.id!] = vocab;
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  /// ✅ TOGGLE SELECT
  void _onSelectVocab(HanziEntity vocab) {
    final id = vocab.id;
    if (id == null) return;

    setState(() {
      if (_selectedVocabs.containsKey(id)) {
        _selectedVocabs.remove(id);
      } else {
        _selectedVocabs[id] = vocab;
      }
    });
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => FilterBottomSheet(
        initLiushu: _liushu,
        initStrokeMin: _strokeMin,
        initStrokeMax: _strokeMax,
        onApply: (liushu, min, max) {
          setState(() {
            _liushu = liushu;
            _strokeMin = min;
            _strokeMax = max;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedIds = _selectedVocabs.keys.toSet();

    return UnfocusWidget(
      child: Scaffold(
        appBar: const CustomAppbar(title: Text('Thêm từ vựng')),
        body: Column(
          children: [
            /// 🔍 SEARCH + FILTER
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Expanded(
                    child: CustomSearchBar(
                      controller: _searchCtrl,
                      hintText: 'Nhập nghĩa tiếng Việt',
                      onChanged: (v) {
                        final value = v.trim();
                        setState(() {
                          _search = value.isEmpty ? null : value;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 8.w),
                  FilterButton(onTap: _openFilter),
                ],
              ),
            ),

            /// 🧠 TAB BAR
            CustomTabBar(controller: _tabController),

            /// 📜 LIST
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  UserVocabList(
                    search: _search,
                    liushu: _liushu,
                    strokeMin: _strokeMin,
                    strokeMax: _strokeMax,
                    onSelect: _onSelectVocab,
                    selectedIds: selectedIds,
                  ),
                  CommunityVocabList(
                    search: _search,
                    liushu: _liushu,
                    strokeMin: _strokeMin,
                    strokeMax: _strokeMax,
                    onSelect: _onSelectVocab,
                    selectedIds: selectedIds,
                  ),
                ],
              ),
            ),
          ],
        ),

        /// 🔘 BUTTON
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
          child: Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Miscellaneous.miscellaneousGeneralsBorder, width: 0.6.w)),
            ),
            child: CustomAdaptiveButton(
              text: 'Thêm từ vựng (${_selectedVocabs.length})',
              width: double.infinity,
              onPressed: _selectedVocabs.isEmpty
                  ? null
                  : () {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => CustomOkCancelDialog(
                    title: 'Xác nhận',
                    content: 'Bạn có muốn thêm các từ vựng đã chọn không?',
                    cancelText: 'Không',
                    confirmText: 'Có',
                    onCancel: () => Navigator.pop(context),
                    onConfirm: () {
                      final vocabs = _selectedVocabs.values.toList();
                      context.pop(vocabs);
                    },
                  ),
                );
              },
            ),
          ),
        ),
        floatingActionButton: GestureDetector(
          onTap: () {
            context.push('/home/detail-class/add-vocab');
          },
          child: Container(
            height: 50.h,
            width: 50.w,
            margin: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Buttons.buttonsPlainLabel,
            ),
            child: const Icon(Icons.add, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
