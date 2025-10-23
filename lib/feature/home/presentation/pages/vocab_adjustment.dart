import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/domain/entities/vocab_entity.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/enums/luc_thu.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/widgets/shared/input_with_label.dart';
import 'package:app_madarin_3081_staff/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class VocabAdjustment extends StatefulWidget {
  final VocabEntity vocab;

  const VocabAdjustment({super.key, required this.vocab});

  @override
  State<VocabAdjustment> createState() => _VocabAdjustmentState();
}

class _VocabAdjustmentState extends State<VocabAdjustment> {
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
  final bool _isImgEditing = false;

  File? _selectedImage;

  LucThu? _selectedLucThu;

  final Map<LucThu, String> lucThuItems = {
    for (var value in LucThu.values) value: value.displayName
  };

  @override
  void initState() {
    super.initState();
    _pinyinCon = TextEditingController(text: widget.vocab.pinyin);
    _radicalCon = TextEditingController(text: widget.vocab.radical);
    _strokeCountCon =
        TextEditingController(text: widget.vocab.strokeCount.toString());
    _meaningCon = TextEditingController(text: widget.vocab.meaning);
    _selectedLucThu = widget.vocab.formationMethod;

    if (widget.vocab.characterImageUrl != null &&
        widget.vocab.characterImageUrl!.isNotEmpty) {
      _selectedImage = File(widget.vocab.characterImageUrl!);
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

  void _onDeleteVocab(BuildContext context) {
    showAppDialog(
      context,
      title: 'Bạn có chắc là sẽ xoá từ vựng này',
      content: 'Thao tác này sẽ xoá vĩnh viễn',
      type: DialogType.okCancel,
      confirmText: 'Đồng ý',
      onConfirm: () {
        context.pop<VocabEntity?>(null);
      },
    );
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
                    color: Miscellaneous.miscellaneousNavBarsIconFill),
                onPressed: () {
                  setState(() {
                    _onDeleteVocab(context);
                  });
                },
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
                  // img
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
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color:
                                    Miscellaneous.miscellaneousGeneralsBorder,
                                width: .5.w),
                            borderRadius: BorderRadius.circular(12.r),
                            image: DecorationImage(
                              image: getImage(
                                _selectedImage?.path ??
                                    widget.vocab.characterImageUrl,
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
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
                      )),
                  Column(
                    spacing: 12.h,
                    children: [
                      SectionHeader(title: "Lục thư"),
                      CustomDropdown<LucThu>(
                        hintText: "Chọn lục thư",
                        items: lucThuItems,
                        value: _selectedLucThu,
                        onChanged: (newValue) {
                          setState(() {
                            _selectedLucThu = newValue;
                          });
                        },
                      )
                    ],
                  ),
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
                            )),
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
                            )),
                      ),
                    ],
                  ),
                  Column(
                    spacing: 12.h,
                    children: [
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
                          )),
                    ],
                  ),
                ],
              ),
            ),
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: _onSaveVocab,
              width: double.infinity,
              text: "Lưu",
            ),
          )),
    );
  }

  void _onSaveVocab() {
    if (_pinyinCon.text.isNotEmpty &&
        _meaningCon.text.isNotEmpty &&
        _radicalCon.text.isNotEmpty &&
        _strokeCountCon.text.isNotEmpty &&
        _selectedLucThu != null) {
      final updatedVocab = VocabEntity(
        id: widget.vocab.id,
        pinyin: _pinyinCon.text,
        meaning: _meaningCon.text,
        radical: _radicalCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text),
        formationMethod: _selectedLucThu,
        characterImageUrl:
            _selectedImage?.path ?? widget.vocab.characterImageUrl,
      );
      context.pop(updatedVocab);
    }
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
}
