import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AttendanceDropdown<T> extends StatefulWidget {
  final Map<T, String> items;
  final T? value;
  final void Function(T?) onChanged;
  final String hintText;
  final TextStyle? hintStyle;
  final IconData suffixIconActive;
  final IconData suffixIconInActive;
  final double? maxHeightDropdown;
  final Color? dropdownBackgroundColor;
  final Color? backgroundColorButton;
  final EdgeInsetsGeometry? paddingButton;
  final EdgeInsetsGeometry? paddingDropdownItems;
  final Widget Function(T item, VoidCallback closeDropdown)? trailingWidgetBuilder;
  final bool showSuffixIcon;

  const AttendanceDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.hintText,
    this.value,
    this.hintStyle,
    this.suffixIconActive = Icons.expand_less,
    this.suffixIconInActive = Icons.expand_more,
    this.maxHeightDropdown,
    this.dropdownBackgroundColor,
    this.backgroundColorButton,
    this.paddingButton,
    this.paddingDropdownItems,
    this.trailingWidgetBuilder,  this.showSuffixIcon = true,
  });

  @override
  State<AttendanceDropdown<T>> createState() => _AttendanceDropdownState<T>();
}

class _AttendanceDropdownState<T> extends State<AttendanceDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  void _toggleDropdown() {
    if (_overlayEntry == null) {
      _showDropdown();
    } else {
      _removeDropdown();
    }
  }

  void _showDropdown() {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final overlay = Overlay.of(context);

    _overlayEntry = OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _removeDropdown,
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height + 4.h),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: widget.maxHeightDropdown ?? 200.h,
                    ),
                    decoration: BoxDecoration(
                      color: widget.dropdownBackgroundColor ?? Colors.white,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: widget.items.length,
                      itemBuilder: (context, index) {
                        final key = widget.items.keys.elementAt(index);
                        final value = widget.items.values.elementAt(index);
                        final isSelected = widget.value == key;

                        return Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                widget.onChanged(key);
                                _removeDropdown();
                              },
                              child: Container(
                                color: Colors.white,
                                padding: widget.paddingDropdownItems ??
                                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        value,
                                        style: TextStyle(
                                          color: isSelected ? Colors.blue : Colors.black87,
                                          fontSize: 16.sp,
                                        ),
                                      ),
                                    ),
                                    if (widget.trailingWidgetBuilder != null)
                                      widget.trailingWidgetBuilder!(key, _removeDropdown),
                                  ],
                                ),
                              ),
                            ),
                            // Border dưới mỗi item
                            Container(
                              height: 1.h,
                              color: Colors.black,
                            ),
                          ],
                        );
                      },
                    ),

                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    overlay?.insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _removeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() => _isOpen = false);
  }

  @override
  Widget build(BuildContext context) {
    final displayText = widget.value != null
        ? widget.items[widget.value] ?? widget.hintText
        : widget.hintText;

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleDropdown,
        child: Container(
          padding: widget.paddingButton ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: widget.backgroundColorButton ?? Colors.red.shade400,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  displayText,
                  style: widget.value != null
                      ? Theme.of(context).textTheme.bodyLarge
                      : widget.hintStyle ?? Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),
                ),
              ),
              if (widget.showSuffixIcon)
                Icon(
                  _isOpen ? widget.suffixIconActive : widget.suffixIconInActive,
                  color: Colors.white,
                  size: 22.sp,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
