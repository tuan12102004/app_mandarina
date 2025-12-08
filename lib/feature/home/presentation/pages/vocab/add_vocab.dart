import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/presentation/blocs/vocabulary_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../widgets/enums/luc_thu.dart';
import '../../widgets/shared/input_with_label.dart';
import '../../widgets/shared/section_header.dart';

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
  String? _selectedLucThu;

  bool _isSaving = false;
  late final VocabularyBloc _vocabBloc;

  @override
  void initState() {
    super.initState();
    _vocabBloc = sl<VocabularyBloc>();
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

  void _onSaveVocab() {
    if (_isSaving) return;

    if (_pinyinCon.text.isEmpty ||
        _meaningCon.text.isEmpty ||
        _radicalCon.text.isEmpty ||
        _strokeCountCon.text.isEmpty ||
        _selectedLucThu == null ||
        _selectedImage == null) {
      showAppSnackbar(
        context,
        content: 'Vui lòng điền đầy đủ các trường và chọn ảnh.',
        snackbarType: SnackbarType.error,
      );
      return;
    }

    setState(() => _isSaving = true);
    showLoading(context);

    _vocabBloc.add(
      VocabularyEvent.addNewVocabulary(
        image: _selectedImage!,
        pinyin: _pinyinCon.text,
        liushuCategory: _selectedLucThu!,
        radical: _radicalCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text) ?? 0,
        meaning: _meaningCon.text,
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

    if (!_isSaving) return;

    // ❌ Failure
    if (state.failure != null) {
      service.fireError();
      Future.delayed(const Duration(milliseconds: 500), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Lỗi',
          content: state.failure!.err,
          type: DialogType.ok,
          confirmText: 'Đồng ý',
        );
      });
      setState(() => _isSaving = false);
      return;
    }

    // ✅ Success
    if (state.success) {
      service.fireCheck();
      Future.delayed(const Duration(milliseconds: 600), () {
        if (!context.mounted) return;
        if (dialogBloc.state.isDialogOpen) context.pop();
        showAppDialog(
          context,
          title: 'Thông báo',
          content: 'Thêm từ vựng thành công',
          type: DialogType.ok,
          confirmText: 'Đồng ý',
          onConfirm: () => context.pop(true),
        );
      });
      setState(() => _isSaving = false);
    }
  }
  final Map<String, String> hanCharacterItems = {
    for (var type in HanCharacterType.values) type.toString().split('.').last: type.displayName
  };
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _vocabBloc,
      child: BlocListener<VocabularyBloc, VocabularyState>(
        listener: _onListenVocabularySave,
        child: UnfocusWidget(
          child: Scaffold(
            appBar: const CustomAppbar(title: Text('Thêm từ vựng')),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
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
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: Miscellaneous
                                        .miscellaneousGeneralsBorder,
                                    width: .5.w),
                                borderRadius: BorderRadius.circular(12.r),
                                image: DecorationImage(
                                  image: _selectedImage == null
                                      ? AssetImage(
                                      'assets/images/camera.png')
                                      : FileImage(_selectedImage!)
                                  as ImageProvider,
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
                        hintText: "Điền tên bính âm",
                        textInputAction: TextInputAction.next,
                      ),

                      Column(
                        spacing: 12.h,
                        children: [
                          SectionHeader(title: "Lục thư"),
                          CustomDropdown<String>(
                            hintText: "Chọn lục thư",
                            items: hanCharacterItems, // dùng Map ở trên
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

                      InputWithLabel(
                        label: "Nghĩa tiếng việt",
                        focusNode: _meaningNode,
                        controller: _meaningCon,
                        textInputAction: TextInputAction.next,
                        hintText: "Điền nghĩa tiếng việt",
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
                text: "Thêm từ vựng",
              ),
            ),
          ),
        ),
      ),
    );
  }
}
