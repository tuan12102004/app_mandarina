// lib/feature/vocabulary/presentation/pages/vocab_adjustment.dart
import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/presentation/blocs/vocabulary_bloc.dart';
import 'package:file_picker/file_picker.dart'; // dùng để pick file; nếu bạn có helper khác thì bỏ import này và hàm pickFile bên dưới
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class VocabAdjustment extends StatefulWidget {
  final HanziEntity vocab;

  const VocabAdjustment({super.key, required this.vocab});

  @override
  State<VocabAdjustment> createState() => _VocabAdjustmentState();
}

class _VocabAdjustmentState extends State<VocabAdjustment> {
  // --- TextEditingControllers và FocusNodes ---
  final _pinyinNode = FocusNode();
  late final TextEditingController _pinyinCon;

  final _radicalNode = FocusNode();
  late final TextEditingController _radicalCon;

  final _strokeCountNode = FocusNode();
  late final TextEditingController _strokeCountCon;

  final _meaningNode = FocusNode();
  late final TextEditingController _meaningCon;

  bool _isPinyinEditing = false;
  bool _isRadicalEditing = false;
  bool _isStrokeCountEditing = false;
  bool _isMeaningEditing = false;
  bool _isSaving = false;
  File? _selectedImage;
  String? _networkImage;

  HanCharacterType? _selectedCharacterType;

  final Map<HanCharacterType, String> hanCharacterItems = {
    for (var value in HanCharacterType.values) value: value.displayName
  };

  late final VocabularyBloc _vocabularyBloc;

  @override
  void initState() {
    super.initState();

    _vocabularyBloc = sl<VocabularyBloc>();

    _pinyinCon = TextEditingController(text: widget.vocab.pinyin);
    _radicalCon = TextEditingController(text: widget.vocab.radical);
    _strokeCountCon =
        TextEditingController(text: widget.vocab.strokeCount?.toString());
    _meaningCon = TextEditingController(text: widget.vocab.meaning);

    _selectedCharacterType = HanCharacterType.values.firstWhere(
      (e) => e.toString().split('.').last == widget.vocab.liushuCategory,
      orElse: () => HanCharacterType.pictograph,
    );

    // ✅ GIỮ URL RIÊNG
    _networkImage = widget.vocab.image;
  }

  @override
  void dispose() {
    _pinyinNode.dispose();
    _pinyinCon.dispose();

    _radicalNode.dispose();
    _radicalCon.dispose();

    _strokeCountNode.dispose();
    _strokeCountCon.dispose();

    _meaningNode.dispose();
    _meaningCon.dispose();
    super.dispose();
  }

  Future<File?> pickFile(BuildContext context) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );
      if (result == null || result.files.isEmpty) return null;
      final path = result.files.single.path;
      if (path == null) return null;
      return File(path);
    } catch (e) {
      debugPrint('pickFile error: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _vocabularyBloc,
      child: BlocListener<VocabularyBloc, VocabularyState>(
        listener: _onListenVocabularySave,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: CustomAppbar(
              title: Text('Chỉnh sửa từ vựng'),
              actions: [
                IconButton(
                  icon: Icon(Icons.delete,
                      color: Miscellaneous.miscellaneousNavBarsIconFill,
                      size: 22.sp),
                  onPressed: () => _onDeleteVocab(context),
                )
              ],
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                  child: Column(
                    children: [
                      // --- Image Picker ---
                      CustomAdaptiveTapEffect(
                        onPressed: () async {
                          final File? pickedFile = await pickFile(context);
                          if (pickedFile != null) {
                            setState(() {
                              _selectedImage = pickedFile;
                            });
                          }
                        },
                        child: SizedBox(
                          width: 190.w,
                          child: AspectRatio(
                            aspectRatio: 1 / 1,
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Miscellaneous
                                        .miscellaneousGeneralsBorder,
                                    width: .5.w),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              clipBehavior: Clip.hardEdge,
                              child: _selectedImage != null
                                  ? Image.file(
                                      _selectedImage!,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    )
                                  : CustomCachedImage(
                                      imagePath: _networkImage,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                      height: double.infinity,
                                    ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // --- Bính âm ---
                      InputWithLabel(
                        label: "Bính âm",
                        focusNode: _pinyinNode,
                        controller: _pinyinCon,
                        textInputAction: TextInputAction.next,
                        hintText: widget.vocab.pinyin ?? '',
                        readOnly: !_isPinyinEditing,
                        suffixIcon: _buildEditToggleIcon(
                          isCurrentlyEditing: _isPinyinEditing,
                          focusNode: _pinyinNode,
                          onToggle: (newValue) {
                            setState(() {
                              _isPinyinEditing = newValue;
                            });
                          },
                        ),
                      ),
                      SizedBox(height: 12.h),

                      // --- Lục thư (Enum mới) ---
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionHeader(title: "Lục thư"),
                          CustomDropdown<HanCharacterType>(
                            hintText: "Chọn lục thư",
                            items: hanCharacterItems,
                            value: _selectedCharacterType,
                            onChanged: (newValue) {
                              setState(() {
                                _selectedCharacterType = newValue;
                              });
                            },
                          )
                        ],
                      ),
                      SizedBox(height: 12.h),

                      // --- Bộ và Số nét ---
                      Row(
                        children: [
                          Expanded(
                            child: InputWithLabel(
                              label: "Bộ",
                              focusNode: _radicalNode,
                              controller: _radicalCon,
                              hintText: widget.vocab.radical ?? '',
                              textInputAction: TextInputAction.next,
                              readOnly: !_isRadicalEditing,
                              suffixIcon: _buildEditToggleIcon(
                                isCurrentlyEditing: _isRadicalEditing,
                                focusNode: _radicalNode,
                                onToggle: (newValue) {
                                  setState(() {
                                    _isRadicalEditing = newValue;
                                  });
                                },
                              ),
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: InputWithLabel(
                              label: "Số nét",
                              focusNode: _strokeCountNode,
                              controller: _strokeCountCon,
                              keyboardType: TextInputType.number,
                              hintText:
                                  widget.vocab.strokeCount?.toString() ?? '',
                              textInputAction: TextInputAction.next,
                              readOnly: !_isStrokeCountEditing,
                              suffixIcon: _buildEditToggleIcon(
                                isCurrentlyEditing: _isStrokeCountEditing,
                                focusNode: _strokeCountNode,
                                onToggle: (newValue) {
                                  setState(() {
                                    _isStrokeCountEditing = newValue;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),

                      // --- Nghĩa tiếng Việt ---
                      InputWithLabel(
                        label: "Nghĩa tiếng việt",
                        focusNode: _meaningNode,
                        controller: _meaningCon,
                        hintText: widget.vocab.meaning ?? '',
                        textInputAction: TextInputAction.next,
                        readOnly: !_isMeaningEditing,
                        suffixIcon: _buildEditToggleIcon(
                          isCurrentlyEditing: _isMeaningEditing,
                          focusNode: _meaningNode,
                          onToggle: (newValue) {
                            setState(() {
                              _isMeaningEditing = newValue;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: CustomAdaptiveButton(
                onPressed: _onSaveVocab,
                width: double.infinity,
                text: "Lưu",
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEditToggleIcon({
    required bool isCurrentlyEditing,
    required FocusNode focusNode,
    required ValueChanged<bool> onToggle,
  }) {
    return CustomAdaptiveTapEffect(
      onPressed: () {
        setState(() {
          onToggle(!isCurrentlyEditing);

          if (!isCurrentlyEditing) {
            focusNode.requestFocus();
          } else {
            focusNode.unfocus();
          }
        });
      },
      child: Icon(
        isCurrentlyEditing ? Icons.check : Icons.edit,
        color: Texts.textsSecondary,
        size: 22.sp,
      ),
    );
  }

  void _onDeleteVocab(BuildContext context) {
    showAppDialog(
      context,
      title: 'Bạn có chắc là sẽ xoá từ vựng này',
      content: 'Thao tác này sẽ xoá vĩnh viễn',
      type: DialogType.okCancel,
      confirmText: 'Đồng ý',
      onConfirm: () {
        context.pop();
        context.pop(true);
      },
    );
  }

  void _onSaveVocab() {
    if (_isSaving) return;

    if (_pinyinCon.text.isEmpty ||
        _meaningCon.text.isEmpty ||
        _radicalCon.text.isEmpty ||
        _strokeCountCon.text.isEmpty ||
        _selectedCharacterType == null) {
      showAppSnackbar(
        context,
        content: 'Vui lòng điền đầy đủ các trường bắt buộc.',
        snackbarType: SnackbarType.error,
      );
      return;
    }

    setState(() => _isSaving = true);
    showLoading(context);

    _vocabularyBloc.add(
      VocabularyEvent.updateVocabulary(
        id: widget.vocab.id!,
        image: _selectedImage,
        // ✅ null nếu không đổi
        oldImage: _networkImage,
        pinyin: _pinyinCon.text,
        radical: _radicalCon.text,
        meaning: _meaningCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text),
        liushuCategory: _selectedCharacterType!.toString().split('.').last,
      ),
    );
  }

  void showLoading(BuildContext context,
      {String rivePath = 'assets/rive_animations/multi_loading_state.riv'}) {
    final service = sl<MultiLoadingStateService>();
    showAppLoading(
      context,
      riveAnimationPath: rivePath,
      onInit: service.init,
    );
  }

  void _onListenVocabularySave(BuildContext context, VocabularyState state) {
    final service = sl<MultiLoadingStateService>();
    final dialogBloc = sl<DialogObserverBloc>();

    // reset flag khi có kết quả
    if (state.failure != null || state.success) {
      setState(() => _isSaving = false);
    }

    if (_isSaving) return;

    /// ❌ Failure
    if (state.failure != null) {
      service.fireError();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!context.mounted) return;

        if (dialogBloc.state.isDialogOpen) {
          context.pop(); // đóng loading
        }

        showAppDialog(
          context,
          title: 'Lỗi',
          content: state.failure!.err,
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
      return;
    }

    /// ✅ Success
    if (state.success) {
      service.fireCheck();

      Future.delayed(const Duration(milliseconds: 600), () {
        if (!context.mounted) return;

        if (dialogBloc.state.isDialogOpen) {
          context.pop(); // đóng loading
        }

        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Chỉnh sửa thành công',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
          onConfirm: () {
            context.pop(true);
          },
        );
      });
    }
  }
}
