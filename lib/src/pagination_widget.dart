import 'package:flutter/material.dart';

import '../utils/screen_breakpoint.dart';

class PaginationWidget extends StatefulWidget {
  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalItems,
    required this.pageSize,
    required this.onPageChanged,
    this.showTotalCount = true,
    this.showJumpInput = true,
    this.style,
  });

  final int currentPage;
  final int totalItems;
  final int pageSize;
  final ValueChanged<int> onPageChanged;
  final bool showTotalCount;
  final bool showJumpInput;
  final PaginationStyle? style;

  @override
  State<PaginationWidget> createState() => _PaginationWidgetState();
}

class _PaginationWidgetState extends State<PaginationWidget> {
  late TextEditingController _pageController;
  late FocusNode _focusNode;
  late int _maxPage;

  @override
  void initState() {
    super.initState();
    _pageController =
        TextEditingController(text: widget.currentPage.toString());
    _focusNode = FocusNode();
    _updateMaxPage();
  }

  @override
  void didUpdateWidget(PaginationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.totalItems != widget.totalItems ||
        oldWidget.pageSize != widget.pageSize) {
      _updateMaxPage();
    }
    if (oldWidget.currentPage != widget.currentPage && !_focusNode.hasFocus) {
      _pageController.text = widget.currentPage.toString();
    }
  }

  void _updateMaxPage() {
    _maxPage = (widget.totalItems / widget.pageSize).ceil();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _jumpToPage(String value) {
    final int? page = int.tryParse(value);

    if (page != null && page >= 1 && page <= _maxPage) {
      widget.onPageChanged(page);
      _focusNode.unfocus();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('页码必须在 1 到 $_maxPage 之间'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      _pageController.text = widget.currentPage.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final PaginationStyle style = widget.style ?? PaginationStyle();

    if (_maxPage <= 1) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: style.containerPadding ??
          EdgeInsets.fromLTRB(
              2, 2, 2, ScreenSizeHelper.isDesktop(context) ? 2 : 16),
      decoration: style.containerDecoration,
      child: Row(
        mainAxisAlignment: style.mainAxisAlignment,
        children: <Widget>[
          if (widget.showTotalCount) ...<Widget>[
            Text(
              '共${widget.totalItems}条',
              style: style.totalCountTextStyle ??
                  theme.textTheme.bodyMedium?.copyWith(
                    color: theme.hintColor,
                  ),
            ),
          ],

          IconButton(
            icon: style.previousIcon,
            onPressed: widget.currentPage > 1
                ? () => widget.onPageChanged(widget.currentPage - 1)
                : null,
            tooltip: style.previousTooltip,
            style: style.previousButtonStyle,
          ),

          Text(
            '${widget.currentPage} / $_maxPage',
            style: style.pageInfoTextStyle ??
                theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),

          IconButton(
            icon: style.nextIcon,
            onPressed: widget.currentPage < _maxPage
                ? () => widget.onPageChanged(widget.currentPage + 1)
                : null,
            tooltip: style.nextTooltip,
            style: style.nextButtonStyle,
          ),

          if (widget.showJumpInput) ...<Widget>[
            SizedBox(width: style.jumpInputSpacing),

            SizedBox(
              width: style.inputWidth,
              child: TextField(
                controller: _pageController,
                focusNode: _focusNode,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: style.inputTextStyle ?? theme.textTheme.bodySmall,
                decoration: InputDecoration(
                  border: style.inputBorder ?? const OutlineInputBorder(),
                  contentPadding: style.inputContentPadding ??
                      const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 8,
                      ),
                  isDense: true,
                  hintText: style.inputHintText,
                  helperText: style.showInputHelper ? '1-$_maxPage' : null,
                  helperMaxLines: 1,
                ),
                onSubmitted: _jumpToPage,
              ),
            ),
            SizedBox(width: style.spacing),

            ElevatedButton(
              onPressed: () => _jumpToPage(_pageController.text),
              style: style.jumpButtonStyle ??
                  ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    minimumSize: const Size(60, 32),
                  ),
              child: Text(style.jumpButtonText),
            ),
          ],
        ],
      ),
    );
  }
}

class PaginationStyle {
  PaginationStyle({
    this.containerPadding,
    this.containerDecoration,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.spacing = 16.0,
    this.jumpInputSpacing = 24.0,
    this.inputWidth = 50.0,
    this.totalCountTextStyle,
    this.pageInfoTextStyle,
    this.inputTextStyle,
    this.inputBorder,
    this.inputContentPadding,
    this.inputHintText = '页码',
    this.showInputHelper = false,
    this.previousIcon = const Icon(Icons.chevron_left),
    this.nextIcon = const Icon(Icons.chevron_right),
    this.previousTooltip = '上一页',
    this.nextTooltip = '下一页',
    this.previousButtonStyle,
    this.nextButtonStyle,
    this.jumpButtonStyle,
    this.jumpButtonText = '跳转',
  });

  final EdgeInsetsGeometry? containerPadding;
  final BoxDecoration? containerDecoration;
  final MainAxisAlignment mainAxisAlignment;
  final double spacing;
  final double jumpInputSpacing;
  final double inputWidth;
  final TextStyle? totalCountTextStyle;
  final TextStyle? pageInfoTextStyle;
  final TextStyle? inputTextStyle;
  final InputBorder? inputBorder;
  final EdgeInsetsGeometry? inputContentPadding;
  final String inputHintText;
  final bool showInputHelper;
  final Widget previousIcon;
  final Widget nextIcon;
  final String previousTooltip;
  final String nextTooltip;
  final ButtonStyle? previousButtonStyle;
  final ButtonStyle? nextButtonStyle;
  final ButtonStyle? jumpButtonStyle;
  final String jumpButtonText;
}
