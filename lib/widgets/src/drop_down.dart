part of '../widgets.dart';

class DropDownItem<T> {
  final Widget? icon;
  String label;
  T value;

  DropDownItem({required this.label, required this.value, this.icon});
}

class CommonDropDownField<T> extends StatefulWidget {
  final List<DropDownItem<T>> items;
  final String hint;
  final String label;
  final FormFieldValidator<T>? validator;
  final ValueChanged<T>? fieldSubmitted;
  final FocusNode? focus;
  final ValueChanged<T?> onChanged;
  final T? value;
  final InputDecoration? decoration;
  final bool? enabled;
  final bool hasIcon;

  const CommonDropDownField({
    required this.items,
    required this.onChanged,
    this.hint = "",
    this.validator,
    this.fieldSubmitted,
    this.focus,
    this.value,
    this.label = "",
    this.decoration,
    this.enabled = true,
    this.hasIcon = true,
    Key? key,
  }) : super(key: key);

  @override
  State<CommonDropDownField<T>> createState() => _CommonDropDownFieldState<T>();
}

class _CommonDropDownFieldState<T> extends State<CommonDropDownField<T>> with AfterLayoutMixin {
  late final FocusNode _focus;
  final _controller = TextEditingController();
  final ValueNotifier<bool> _isOptionVisible = ValueNotifier(false);
  final _scrollController = ScrollController();
  final GlobalKey<FormFieldState> _key = GlobalKey<FormFieldState>();
  final ValueNotifier<DropDownItem<T>?> _selectedItem = ValueNotifier(null);

  @override
  void initState() {
    _focus = widget.focus ?? FocusNode();
    _selectedItem.addListener(_selectedItemListener);
    if (widget.value != null) {
      _selectedItem.value = widget.items.firstWhere((element) => element.value == widget.value);
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant CommonDropDownField<T> oldWidget) {
    if (widget.value != null) {
      _selectedItem.value = widget.items.firstWhere((element) => element.value == widget.value);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void afterFirstLayout(BuildContext context) {
    _focus.addListener(_focusListener);
  }

  @override
  void dispose() {
    _focus.removeListener(_focusListener);
    _selectedItem.removeListener(_selectedItemListener);
    super.dispose();
  }

  void _focusListener() {
    if (_focus.hasPrimaryFocus) {
      _isOptionVisible.value = true;
      _key.currentState?.reset();
    } else {
      _isOptionVisible.value = false;
      _scrollController.jumpTo(0);
    }
  }

  void _selectedItemListener() {
    if (_selectedItem.value != null) {
      Timer.run(() => _controller.text = _selectedItem.value!.label);
    }
  }

  void _onOptionSelected(DropDownItem<T> item) {
    _isOptionVisible.value = false;
    widget.onChanged(item.value);
    _selectedItem.value = item;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label.isNotEmpty) ...[
          Text(
            widget.label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const Gap(8),
        ],
        ValueListenableBuilder<DropDownItem<T>?>(
          valueListenable: _selectedItem,
          builder: (context, value, _) {
            return TextFormField(
              key: _key,
              controller: _controller,
              readOnly: true,
              focusNode: _focus,
              enabled: widget.enabled,
              onTap: () => _isOptionVisible.value = !_isOptionVisible.value,
              validator: (_) => widget.validator?.call(widget.value),
              style: context.textTheme.bodyLarge?.copyWith(color: context.colorScheme.onTertiary,fontSize: 14,fontWeight: FontWeight.w600),
              decoration: (widget.decoration ?? const InputDecoration()).copyWith(
                hintText: widget.hint,
                hintStyle: context.textTheme.bodyLarge,
                prefixIcon: value?.icon == null
                    ? null
                    : Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: value?.icon),
                suffixIcon: ActionIcon(
                  onPressed: () => _isOptionVisible.value = !_isOptionVisible.value,
                  icon: widget.hasIcon ? ValueListenableBuilder<bool>(
                    valueListenable: _isOptionVisible,
                    builder: (context, isVisible, child) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 100),
                        transform: Matrix4.rotationZ(isVisible ? math.pi / 2 : 0),
                        transformAlignment: Alignment.center,
                        child: AppImage.squareAsset(
                          AppImages.arrowRight,
                          size: 24,
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      );
                    },
                  ) : const SizedBox.shrink(),
                ),
              ),
            );
          },
        ),
        ValueListenableBuilder<bool>(
          valueListenable: _isOptionVisible,
          builder: (context, isVisible, child) {
            return SizedBox(
              height: isVisible ? 160 : null,
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  return true;
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Material(
                    elevation: 4,
                    color: context.colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(12),
                        ),
                        side: BorderSide(color: context.colorScheme.surfaceVariant)),
                    clipBehavior: Clip.hardEdge,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      height: isVisible ? 200 : 0,
                      child: MediaQuery(
                        data: context.mediaQuery.copyWith(padding: const EdgeInsets.only(top: 0, bottom: 16)),
                        child: PrimaryScrollController(
                          controller: _scrollController,
                          child: Scrollbar(
                            child: ListView.builder(
                              itemCount: widget.items.length,
                              itemBuilder: (context, index) {
                                final item = widget.items[index];
                                return ListTile(
                                  dense: true,
                                  leading: item.icon,
                                  horizontalTitleGap: 0,
                                  title: Text(item.label,
                                      style: item.value == _selectedItem.value?.value
                                          ? context.textTheme.bodyLarge!.copyWith(
                                              color: context.colorScheme.primary,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            )
                                          : context.textTheme.bodyLarge),
                                  onTap: () => _onOptionSelected(item),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
