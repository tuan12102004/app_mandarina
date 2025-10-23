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

class AddVocab extends StatefulWidget {
  const AddVocab({super.key});

  @override
  State<AddVocab> createState() => _AddVocabState();
}

class _AddVocabState extends State<AddVocab> {
  final _pinyinNode = FocusNode();
  final _pinyinCon = TextEditingController();

  final _radicalNode = FocusNode();
  final _radicalCon = TextEditingController();

  final _strokeCountNode = FocusNode();
  final _strokeCountCon = TextEditingController();

  final _meaningNode = FocusNode();
  final _meaningCon = TextEditingController();

  File? _selectedImage;

  LucThu? _selectedLucThu;

  final Map<LucThu, String> lucThuItems = {
    for (var value in LucThu.values) value: value.displayName
  };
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

  void _onAddVocab() {
    if (_pinyinCon.text.isNotEmpty &&
        _meaningCon.text.isNotEmpty &&
        _radicalCon.text.isNotEmpty &&
        _strokeCountCon.text.isNotEmpty &&
        _selectedLucThu != null) {
      final newVocab = VocabEntity(
        id: DateTime.now().millisecondsSinceEpoch,
        pinyin: _pinyinCon.text,
        meaning: _meaningCon.text,
        radical: _radicalCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text),
        formationMethod: _selectedLucThu,
        characterImageUrl: _selectedImage?.path,
      );
      context.pop(newVocab);
      showAppSnackbar(
        context,
        content: "Thêm từ vựng thành công!",
        snackbarType: SnackbarType.success,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return UnfocusWidget(
      child: Scaffold(
          appBar: const CustomAppbar(
            title: Text('Thêm từ vựng'),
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
                                image: _selectedImage == null
                                    ? AssetImage(Assets.images.camera.path)
                                    : FileImage(_selectedImage!)
                                        as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          )),
                    ),
                  ),
                  InputWithLabel(
                    label: "Bính âm",
                    focusNode: _pinyinNode,
                    controller: _pinyinCon,
                    hintText: "Điền tên bính âm",
                    textInputAction: TextInputAction.next,
                  ),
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
                          textInputAction: TextInputAction.next,
                          hintText: "Điền bộ",
                        ),
                      ),
                      Expanded(
                        child: InputWithLabel(
                          label: "Số nét",
                          focusNode: _strokeCountNode,
                          controller: _strokeCountCon,
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.number,
                          hintText: "Số nét",
                        ),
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
                        textInputAction: TextInputAction.next,
                        hintText: "Điền nghĩa tiếng việt",
                      )
                    ],
                  ),
                ],
              ),
            ),
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            child: CustomAdaptiveButton(
              onPressed: _onAddVocab,
              width: double.infinity,
              text: "Thêm từ vựng",
            ),
          )),
    );
  }
}
