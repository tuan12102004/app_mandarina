import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:flutter/material.dart';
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

  File? _selectedImage;

  HanCharacterType? _selectedCharacterType;

  final Map<HanCharacterType, String> hanCharacterItems = {
    for (var value in HanCharacterType.values) value: value.displayName
  };

  @override
  void initState() {
    super.initState();

    _pinyinCon = TextEditingController(text: widget.vocab.pinyin);
    _radicalCon = TextEditingController(text: widget.vocab.radical);
    _strokeCountCon =
        TextEditingController(text: widget.vocab.strokeCount?.toString());
    _meaningCon = TextEditingController(text: widget.vocab.meaning);

    // --- map String sang enum HanCharacterType với fallback null ---
    _selectedCharacterType = HanCharacterType.values.firstWhere(
      (e) => e.toString().split('.').last == widget.vocab.liushuCategory,
      orElse: () => HanCharacterType.pictograph, // hoặc enum mặc định bạn muốn
    );

    // --- file image ---
    if (widget.vocab.image != null && widget.vocab.image!.isNotEmpty) {
      _selectedImage = File(widget.vocab.image!);
    }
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

  void _onSaveVocab() {
    if (_pinyinCon.text.isNotEmpty &&
        _meaningCon.text.isNotEmpty &&
        _radicalCon.text.isNotEmpty &&
        _strokeCountCon.text.isNotEmpty &&
        _selectedCharacterType != null) {
      final updatedVocab = HanziEntity(
        id: widget.vocab.id,
        pinyin: _pinyinCon.text,
        meaning: _meaningCon.text,
        radical: _radicalCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text),
        liushuCategory: _selectedCharacterType!.toString().split('.').last,
        image: _selectedImage?.path ?? widget.vocab.image,
      );
      context.pop(updatedVocab);
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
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
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
              child: Column(
                spacing: 32.h,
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
                                color:
                                    Miscellaneous.miscellaneousGeneralsBorder,
                                width: .5.w),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: CustomCachedImage(
                            imagePath:
                                _selectedImage?.path ?? widget.vocab.image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // --- Bính âm ---
                  InputWithLabel(
                    label: "Bính âm",
                    focusNode: _pinyinNode,
                    controller: _pinyinCon,
                    textInputAction: TextInputAction.next,
                    hintText: widget.vocab.pinyin!,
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
                  // --- Lục thư (Enum mới) ---
                  Column(
                    spacing: 12.h,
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
                  // --- Bộ và Số nét ---
                  Row(
                    spacing: 16.w,
                    children: [
                      Expanded(
                        child: InputWithLabel(
                          label: "Bộ",
                          focusNode: _radicalNode,
                          controller: _radicalCon,
                          hintText: widget.vocab.radical!,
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
                      Expanded(
                        child: InputWithLabel(
                          label: "Số nét",
                          focusNode: _strokeCountNode,
                          controller: _strokeCountCon,
                          keyboardType: TextInputType.number,
                          hintText: widget.vocab.strokeCount.toString(),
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
                  // --- Nghĩa tiếng Việt ---
                  InputWithLabel(
                    label: "Nghĩa tiếng việt",
                    focusNode: _meaningNode,
                    controller: _meaningCon,
                    hintText: widget.vocab.meaning!,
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
        context.pop(true);
      },
    );
  }
}
