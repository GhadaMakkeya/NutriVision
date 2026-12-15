import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nutrivision/core/theme/app_colors/custom_app_colors.dart';

class HomeSearchBar extends StatelessWidget {
  const HomeSearchBar({
    super.key,
    required this.hintText,
    this.controller,
    this.readOnly = false,
    this.prefixIcon = Icons.search_rounded,
    this.onTap,
    this.onChanged,
  });

  final String hintText;
  final TextEditingController? controller;
  final bool readOnly;
  final IconData prefixIcon;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<CustomAppColors>()!;

    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: Icon(prefixIcon, color: colors.muted, size: 22.r),
      ),
    );
  }
}
