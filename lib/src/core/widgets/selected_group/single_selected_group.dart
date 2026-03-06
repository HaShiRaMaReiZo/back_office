import 'package:back_officemape/src/core/core.dart';
import 'package:flutter/material.dart';

class SingleSelectedGroup<T> extends StatefulWidget {
  const SingleSelectedGroup({
    super.key,
    required this.items,
    required this.labelParser,
    required this.onSelectChanged,
    required this.selectedItem,
    this.label,
    this.canWrap = false,
    this.textStyle,
    this.labelStyle,
    this.required = false,
  });

  final List<T> items;
  final String Function(T item) labelParser;
  final Function(T item)? onSelectChanged;
  final T? selectedItem;

  final String? label;
  final bool canWrap;
  final TextStyle? textStyle, labelStyle;
  final bool required;

  @override
  State<SingleSelectedGroup<T>> createState() => _SingleSelectedGroupState<T>();
}

class _SingleSelectedGroupState<T> extends State<SingleSelectedGroup<T>>
    with TickerProviderStateMixin {
  late TabController _controller = TabController(
      length: widget.items.length,
      vsync: this,
      initialIndex: widget.selectedItem == null
          ? 0
          : widget.items.indexOf(widget.selectedItem as T));

  @override
  void didUpdateWidget(covariant SingleSelectedGroup<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items.length != widget.items.length ||
        oldWidget.selectedItem != widget.selectedItem) {
      _controller.dispose();
      _controller = TabController(
        length: widget.items.length,
        vsync: this,
        initialIndex: widget.selectedItem == null
            ? 0
            : widget.items.indexOf(widget.selectedItem as T),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.getColorScheme();
    final child = SizedBox(
      height: 35,
      child: IgnorePointer(
        ignoring: widget.onSelectChanged == null,
        child: Opacity(
          opacity: widget.onSelectChanged == null ? .6 : 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(.45),
              borderRadius: kBorderRadius28,
            ),
            child: TabBar(
              controller: _controller,
              indicator: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: kBorderRadius28,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              onTap: (index) {
                FocusScope.of(context).requestFocus(FocusNode());
                widget.onSelectChanged!.call(widget.items[index]);
              },
              splashBorderRadius: kBorderRadius28,
              labelColor: colorScheme.onPrimary,
              unselectedLabelColor: colorScheme.onSurface,
              labelStyle: const TextStyle(fontSize: 13),
              tabs: widget.items.map((item) {
                return Tab(
                  text: widget.labelParser(item),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );

    if (widget.label != null && widget.label?.isNotEmpty == true) {
      return child;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label ?? ''),
        child,
      ],
    );
  }
}
