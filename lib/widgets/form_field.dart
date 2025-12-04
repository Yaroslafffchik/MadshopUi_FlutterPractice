import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:madshop_ui_potapkin/theme/app_assets.dart';
import 'package:madshop_ui_potapkin/theme/app_colors.dart';

class AppFormField extends StatefulWidget {
  final String placeholder;
  final bool showEyeIcon;
  final bool showFlagPicker;

  final List<Map<String, String>> _flags = [
    {'code': 'RU', 'asset': AppAssets.russianFlag},
    {'code': 'US', 'asset': AppAssets.usaFlag},
    {'code': 'UA', 'asset': AppAssets.ukraineFlag},
    {'code': 'DE', 'asset': AppAssets.germanyFlag},
    {'code': 'FR', 'asset': AppAssets.franceFlag},
    {'code': 'IT', 'asset': AppAssets.italyFlag},
    {'code': 'ES', 'asset': AppAssets.spainFlag},
  ];

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;

  final double? width;
  final double? height;

  // Новые опциональные стили
  final TextStyle? hintStyle;
  final TextStyle? inputTextStyle;

  // Новое: nullable цвет фона поля (тип Color?)
  final Color? backgroundColor;

  AppFormField({
    super.key,
    this.placeholder = '<empty>',
    this.showEyeIcon = false,
    this.showFlagPicker = false,
    this.controller,
    this.onChanged,
    this.keyboardType,
    this.width,
    this.height,
    this.hintStyle,
    this.inputTextStyle,
    this.backgroundColor,
  });

  @override
  State<AppFormField> createState() => _AppFormFieldState();
}

class _AppFormFieldState extends State<AppFormField> {
  late TextEditingController _controller;
  bool _obscure = false;
  String? _selectedFlag;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _obscure = widget.showEyeIcon;
    if (widget.showFlagPicker && widget._flags.isNotEmpty) {
      _selectedFlag = widget._flags.first['asset'];
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  Widget _eyeWidget() {
    return GestureDetector(
      onTap: () => setState(() => _obscure = !_obscure),
      child: SizedBox(
        width: 40,
        height: double.infinity,
        child: Center(
          child: Icon(
            _obscure ? Icons.visibility_off : Icons.visibility,
            color: AppColors.black,
            size: 20,
          ),
        ),
      ),
    );
  }

  Widget? _buildFlagPicker(double fieldHeight, TextStyle finalHintStyle) {
    if (!widget.showFlagPicker || _selectedFlag == null) return null;

    const double flagW = 28;
    const double flagH = 20;
    const double containerW = 56;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SizedBox(
        width: containerW,
        height: fieldHeight,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(60),
          clipBehavior: Clip.hardEdge,
          child: Material(
            color: Colors.transparent,
            child: Theme(
              data: Theme.of(context).copyWith(
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
                splashFactory: NoSplash.splashFactory,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedFlag,
                  icon: const SizedBox.shrink(),
                  isDense: true,
                  isExpanded: false,
                  alignment: Alignment.center,
                  underline: const SizedBox.shrink(),
                  dropdownColor: AppColors.white,
                  selectedItemBuilder: (context) {
                    return widget._flags.map((f) {
                      final asset = f['asset']!;
                      return Padding(
                        padding: const EdgeInsets.only(left: 6, right: 6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SizedBox(
                              width: flagW,
                              height: flagH,
                              child: SvgPicture.asset(
                                asset,
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('|', style: finalHintStyle),
                          ],
                        ),
                      );
                    }).toList();
                  },
                  items: widget._flags.map((f) {
                    final asset = f['asset']!;
                    final code = f['code'] ?? '';
                    return DropdownMenuItem<String>(
                      value: asset,
                      child: Row(
                        children: [
                          SizedBox(
                            width: flagW,
                            height: flagH,
                            child: SvgPicture.asset(asset, fit: BoxFit.contain),
                          ),
                          const SizedBox(width: 8),
                          Text(code, style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (asset) {
                    setState(() {
                      _selectedFlag = asset;
                    });
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // прежние дефолты — используются если не передали через конструктор
    final defaultHintStyle = TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w500,
      fontSize: 14,
      color: AppColors.fontGrey,
    );

    final defaultInputTextStyle = TextStyle(
      fontFamily: 'Poppins',
      fontWeight: FontWeight.w900,
      fontSize: 14,
      color: AppColors.fontBlack,
    );

    final hintStyleFinal = widget.hintStyle ?? defaultHintStyle;
    final inputTextStyleFinal = widget.inputTextStyle ?? defaultInputTextStyle;

    // используем либо переданный цвет, либо дефолтный AppColors.fieldGrey
    final Color background = widget.backgroundColor ?? AppColors.fieldGrey;

    final borderRadius = BorderRadius.circular(60);
    final bool hasHeight = widget.height != null;
    final double? fieldHeight = widget.height;

    if (!hasHeight) {
      return SizedBox(
        width: widget.width,
        child: TextFormField(
          controller: _controller,
          keyboardType: widget.keyboardType ?? TextInputType.text,
          obscureText: _obscure,
          style: inputTextStyleFinal,
          textAlignVertical: TextAlignVertical.center,
          decoration: InputDecoration(
            filled: true,
            fillColor: background,
            hintText: widget.placeholder,
            hintStyle: hintStyleFinal,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
              horizontal: 12,
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            prefixIcon: widget.showFlagPicker && _selectedFlag != null
                ? Padding(
                    padding: const EdgeInsets.only(left: 12, right: 6),
                    child: SizedBox(
                      width: 56,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 28,
                            height: 20,
                            child: SvgPicture.asset(
                              _selectedFlag!,
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('|', style: hintStyleFinal),
                        ],
                      ),
                    ),
                  )
                : null,
            suffixIcon: widget.showEyeIcon ? _eyeWidget() : null,
            suffixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),
            border: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: borderRadius,
              borderSide: BorderSide.none,
            ),
          ),
          onChanged: widget.onChanged,
        ),
      );
    }

    // поле с фиксированной высотой — рисуем контейнер вручную, чтобы гарантированно заполнить высоту
    final flagWidget = _buildFlagPicker(fieldHeight!, hintStyleFinal);
    final eye = widget.showEyeIcon ? _eyeWidget() : null;

    return SizedBox(
      width: widget.width,
      child: Container(
        height: fieldHeight,
        decoration: BoxDecoration(
          color: background,
          borderRadius: borderRadius,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            if (flagWidget != null) flagWidget,
            Expanded(
              child: TextFormField(
                controller: _controller,
                keyboardType: widget.keyboardType ?? TextInputType.text,
                obscureText: _obscure,
                style: inputTextStyleFinal,
                maxLines: 1,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration.collapsed(
                  hintText: widget.placeholder,
                  hintStyle: hintStyleFinal,
                ),
                onChanged: widget.onChanged,
              ),
            ),
            if (eye != null) eye,
          ],
        ),
      ),
    );
  }
}
