import 'dart:io';
import 'package:app_madarin_3081_staff/common/common_module.dart';
import 'package:app_madarin_3081_staff/core/core_module.dart';
import 'package:app_madarin_3081_staff/feature/home/presentation/home_module.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/domain/entities/hanzi_entity.dart';
import 'package:app_madarin_3081_staff/feature/vocabulary/presentation/blocs/vocabulary_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../common/blocs/permission/permission_bloc.dart';
import '../../../../../common/enums/pending_image_action.dart';
import '../../../../../common/widgets/custom_pick_image_dialog.dart';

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
  late final SelectBloc<File?> _selectedImageBloc;
  String? _networkImage;

  late final SelectBloc<HanCharacterType?> _selectedCharacterBloc;

  final Map<HanCharacterType, String> hanCharacterItems = {
    for (var value in HanCharacterType.values) value: value.displayName
  };

  late final VocabularyBloc _vocabularyBloc;

  PendingImageAction? _pendingImageAction;
  late final PermissionBloc _permissionBloc;

  @override
  void initState() {
    super.initState();

    _vocabularyBloc = sl<VocabularyBloc>();
    _permissionBloc = sl<PermissionBloc>();

    _pinyinCon = TextEditingController(text: widget.vocab.pinyin);
    _radicalCon = TextEditingController(text: widget.vocab.radical);
    _strokeCountCon =
        TextEditingController(text: widget.vocab.strokeCount?.toString());
    _meaningCon = TextEditingController(text: widget.vocab.meaning);

    _selectedCharacterBloc = SelectBloc<HanCharacterType?>();
    _selectedCharacterBloc.add(SelectEvent.select(
      value: widget.vocab.liushuCategory != null
          ? HanCharacterType.values.firstWhere(
            (e) =>
        e
            .toString()
            .split('.')
            .last == widget.vocab.liushuCategory,
        orElse: () => HanCharacterType.pictograph,
      )
          : HanCharacterType.pictograph,
    ));

    _networkImage = widget.vocab.image;
    _selectedImageBloc = SelectBloc<File?>();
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

    _selectedImageBloc.close();
    super.dispose();
  }

  void _onSaveVocab() {
    if (_isSaving) return;

    // Lấy ảnh đã chọn từ SelectBloc
    final selectedImage = _selectedImageBloc.state is Selected<File?>
        ? (_selectedImageBloc.state as Selected<File?>).value
        : null;

    // Lấy lục thư đã chọn từ SelectBloc
    final selectedCharacter = _selectedCharacterBloc.state is Selected<
        HanCharacterType?>
        ? (_selectedCharacterBloc.state as Selected<HanCharacterType?>).value
        : null;

    if (_pinyinCon.text.isEmpty ||
        _meaningCon.text.isEmpty ||
        _radicalCon.text.isEmpty ||
        _strokeCountCon.text.isEmpty ||
        selectedCharacter == null) {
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
        image: selectedImage,
        oldImage: _networkImage,
        pinyin: _pinyinCon.text,
        radical: _radicalCon.text,
        meaning: _meaningCon.text,
        strokeCount: int.tryParse(_strokeCountCon.text),
        liushuCategory: selectedCharacter
            .toString()
            .split('.')
            .last,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: _vocabularyBloc),
        BlocProvider.value(
            value: _permissionBloc),
      ],
      child: BlocListener<PermissionBloc, PermissionState>(
        listener: _onPermissionChanged,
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
                                  isScrollControlled: false,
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
                                    );                                  },
                                );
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
                                    child: imageFile != null
                                        ? Image.file(
                                      imageFile,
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
                            );
                          },
                        ),
                        // --- Bính âm ---
                        InputWithLabel(
                          label: "Bính âm",
                          spacing: 4.h,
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
                        // --- Lục thư (Enum mới) ---
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4.h,
                          children: [
                            SectionHeader(title: "Lục thư"),
                            BlocBuilder<
                                SelectBloc<HanCharacterType?>,
                                SelectState<HanCharacterType?>>(
                              bloc: _selectedCharacterBloc,
                              builder: (context, state) {
                                final selectedValue =
                                state is Selected<HanCharacterType?>
                                    ? state.value
                                    : null;

                                return CustomDropdown<HanCharacterType>(
                                  hintText: "Chọn lục thư",
                                  items: hanCharacterItems,
                                  // Map<HanCharacterType, String>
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
                        // --- Bộ và Số nét ---
                        Row(
                          spacing: 16.w,
                          children: [
                            Expanded(
                              child: InputWithLabel(
                                label: "Bộ",
                                spacing: 4.h,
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
                            Expanded(
                              child: InputWithLabel(
                                label: "Số nét",
                                spacing: 4.h,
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
                        // --- Nghĩa tiếng Việt ---
                        InputWithLabel(
                          label: "Nghĩa tiếng việt",
                          spacing: 4.h,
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

  Future<void> _pickFromLibrary() async {
    try {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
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
        imageQuality: 85,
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

  void _onPermissionChanged(BuildContext context, PermissionState state) {
    state.whenOrNull(
      granted: () {
        if (_pendingImageAction == PendingImageAction.gallery) {
          _pickFromLibrary();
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
