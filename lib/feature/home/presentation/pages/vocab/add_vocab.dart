import 'dart:io';

import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/presentation/blocs/vocabulary_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../common/blocs/permission/permission_bloc.dart';
import '../../../../../common/enums/pending_image_action.dart';
import '../../../../../common/widgets/custom_pick_image_dialog.dart';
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

  late final SelectBloc<File?> _selectedImageBloc;
  late final SelectBloc<HanCharacterType?> _selectedCharacterBloc;

  bool _isSaving = false;
  late final VocabularyBloc _vocabBloc;
  PendingImageAction? _pendingImageAction;
  late final PermissionBloc _permissionBloc;

  @override
  void initState() {
    super.initState();
    _vocabBloc = sl<VocabularyBloc>();
    _permissionBloc = sl<PermissionBloc>();

    _selectedImageBloc = SelectBloc<File?>();
    _selectedImageBloc.add(SelectEvent.select(value: null));

    _selectedCharacterBloc = SelectBloc<HanCharacterType?>();
    _selectedCharacterBloc.add(SelectEvent.select(value: null));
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

  final Map<String, String> hanCharacterItems = {
    for (var type in HanCharacterType.values)
      type.toString().split('.').last: type.displayName
  };

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: _vocabBloc,
        ),
        BlocProvider.value(
          value: _permissionBloc,
        ),
      ],
      child: BlocListener<PermissionBloc, PermissionState>(
        listener: _onPermissionChanged,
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
                        BlocBuilder<SelectBloc<File?>, SelectState<File?>>(
                          bloc: _selectedImageBloc,
                          builder: (context, state) {
                            final imageFile =
                                state is Selected<File?> ? state.value : null;

                            return CustomAdaptiveTapEffect(
                              onPressed: () async {
                                showModalBottomSheet(
                                  context: context,
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(16)),
                                  ),
                                  builder: (_) {
                                    return CustomPickImageDialog(
                                      onPickFromLibrary: () async {
                                        Navigator.pop(context);
                                        _pendingImageAction = PendingImageAction.gallery;

                                        final status = await Permission.camera.status;
                                        if (status.isGranted) {
                                          _pickFromLibrary();
                                          _pendingImageAction = null;
                                        } else {
                                          _permissionBloc.add(RequestPermissions());
                                        }
                                      },

                                      onTakenFromCamera: () async {
                                        Navigator.pop(context);
                                        _pendingImageAction = PendingImageAction.camera;

                                        final status = await Permission.camera.status;
                                        if (status.isGranted) {
                                          _takeFromCamera();
                                          _pendingImageAction = null;
                                        } else {
                                          _permissionBloc.add(RequestPermissions());
                                        }
                                      },
                                    );
                                  },
                                );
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
                                        image: imageFile == null
                                            ? AssetImage(
                                                    'assets/images/camera.png')
                                                as ImageProvider
                                            : FileImage(imageFile),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        InputWithLabel(
                          label: "Bính âm",
                          spacing: 4.h,
                          focusNode: _pinyinNode,
                          controller: _pinyinCon,
                          hintText: "Điền tên bính âm",
                          textInputAction: TextInputAction.next,
                        ),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4.h,
                          children: [
                            SectionHeader(title: "Lục thư"),
                            BlocBuilder<SelectBloc<HanCharacterType?>,
                                SelectState<HanCharacterType?>>(
                              bloc: _selectedCharacterBloc,
                              builder: (context, state) {
                                final selectedValue =
                                    state is Selected<HanCharacterType?>
                                        ? state.value
                                        : null;

                                return CustomDropdown<HanCharacterType>(
                                  hintText: "Chọn lục thư",
                                  items: {
                                    for (var type in HanCharacterType.values)
                                      type: type.displayName
                                  },
                                  value: selectedValue,
                                  onChanged: (newValue) {
                                    _selectedCharacterBloc.add(
                                        SelectEvent.select(value: newValue));
                                  },
                                );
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
                                spacing: 4.h,
                                focusNode: _radicalNode,
                                controller: _radicalCon,
                                textInputAction: TextInputAction.next,
                                hintText: "Điền bộ",
                              ),
                            ),
                            Expanded(
                              child: InputWithLabel(
                                spacing: 4.h,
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
                          spacing: 4.h,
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
      ),
    );
  }

  Future<void> _pickFromLibrary() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (image == null) return;

      _selectedImageBloc.add(SelectEvent.select(value: File(image.path)));
    } catch (e) {
      if (!mounted) return;

      showAppSnackbar(
        context,
        content: "Không thể chọn ảnh",
        snackbarType: SnackbarType.error,
      );
    }
  }

  Future<void> _takeFromCamera() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 50,
      );

      if (image == null) return;

      _selectedImageBloc.add(SelectEvent.select(value: File(image.path)));
    } catch (e) {
      if (!mounted) return;

      showAppSnackbar(
        context,
        content: "Không thể chụp ảnh",
        snackbarType: SnackbarType.error,
      );
    }
  }

  Future<File?> _pickFile(BuildContext context) async {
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

    // Lấy ảnh đã chọn
    final state = _selectedImageBloc.state;
    final selectedImage = state is Selected<File?> ? state.value : null;

    // Lấy Lục Thư đã chọn từ SelectBloc
    final selectedCharacter = _selectedCharacterBloc.state
            is Selected<HanCharacterType?>
        ? (_selectedCharacterBloc.state as Selected<HanCharacterType?>).value
        : null;

    // Kiểm tra các trường bắt buộc
    if (selectedImage == null ||
        _pinyinCon.text.isEmpty ||
        _meaningCon.text.isEmpty ||
        _radicalCon.text.isEmpty ||
        _strokeCountCon.text.isEmpty ||
        selectedCharacter == null) {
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
        image: selectedImage,
        pinyin: _pinyinCon.text,
        liushuCategory: selectedCharacter.toString().split('.').last,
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

  void _onPermissionChanged(BuildContext context, PermissionState state) {
    state.whenOrNull(
      granted: () async {
        if (_pendingImageAction == PendingImageAction.gallery) {
          final pickedFile = await _pickFile(context);
          if (pickedFile != null) {
            _selectedImageBloc.add(SelectEvent.select(value: pickedFile));
          }
        } else if (_pendingImageAction == PendingImageAction.camera) {
          _takeFromCamera();
        }
        _pendingImageAction = null;
      },

      denied: () {
        // lúc này mới request
        _permissionBloc.add(RequestPermissions());
      },

      permanentlyDenied: () {
        showAppDialog(
          context,
          title: 'Cần cấp quyền',
          content: 'Vui lòng vào Cài đặt để cấp quyền Camera / Ảnh',
          type: DialogType.ok,
          onConfirm: () {
            _permissionBloc.add(OpenAppSettings());
          },
        );
      },
    );
  }
}
