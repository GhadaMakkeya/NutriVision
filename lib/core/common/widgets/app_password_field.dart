import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/generated/l10n.dart';

import 'app_text_form_field.dart';

class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    required this.label,
    this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.textInputAction,
    this.enabled = true,
    super.key,
  });

  final String label;
  final String? hintText;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final TextInputAction? textInputAction;
  final bool enabled;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return AppTextFormField(
      label: widget.label,
      hintText: widget.hintText,
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      keyboardType: TextInputType.visiblePassword,
      textDirection: TextDirection.ltr,
      textInputAction: widget.textInputAction,
      prefixIcon: Icons.lock_outline,
      obscureText: _obscureText,

      enabled: widget.enabled,
      suffixIcon: IconButton(
        tooltip: _obscureText
            ? S.of(context).showPassword
            : S.of(context).hidePassword,
        onPressed: widget.enabled
            ? () => setState(() => _obscureText = !_obscureText)
            : null,
        icon: Icon(
          _obscureText
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          size: 18.r,
        ),
      ),
    );
  }
}
