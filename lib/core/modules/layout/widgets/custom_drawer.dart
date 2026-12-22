import 'package:flutter/material.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatelessWidget {
  final VoidCallback onGoToHome;

  const CustomDrawer({super.key, required this.onGoToHome});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppConfigProvider>(context);
    final lang = provider.appLanguage;

    return Drawer(
      backgroundColor: AppColors.blackColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            color: AppColors.whiteColor,
            child: Center(
              child: Text(
                AppStrings.get('newsApp', lang),
                style: const TextStyle(
                  color: AppColors.blackColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    onGoToHome();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.home_outlined,
                          color: AppColors.whiteColor,
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          AppStrings.get('goToHome', lang),
                          style: const TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Divider(
                  color: AppColors.whiteColor.withValues(alpha: 0.5),
                  thickness: 1,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(
                      Icons.format_paint_outlined,
                      color: AppColors.whiteColor,
                      size: 26,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppStrings.get('theme', lang),
                      style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildDropdown<ThemeMode>(
                  value: provider.appTheme,
                  items: [
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text(AppStrings.get('dark', lang)),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text(AppStrings.get('light', lang)),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      provider.changeTheme(val);
                    }
                  },
                ),
                const SizedBox(height: 20),
                Divider(
                  color: AppColors.whiteColor.withValues(alpha: 0.5),
                  thickness: 1,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(
                      Icons.language_outlined,
                      color: AppColors.whiteColor,
                      size: 26,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppStrings.get('language', lang),
                      style: const TextStyle(
                        color: AppColors.whiteColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildDropdown<String>(
                  value: provider.appLanguage,
                  items: [
                    DropdownMenuItem(
                      value: 'en',
                      child: Text(AppStrings.get('english', lang)),
                    ),
                    DropdownMenuItem(
                      value: 'ar',
                      child: Text(AppStrings.get('arabic', lang)),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      provider.changeLanguage(val);
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.whiteColor, width: 1.5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          dropdownColor: AppColors.blackColor,
          icon: const Icon(
            Icons.arrow_drop_down,
            color: AppColors.whiteColor,
            size: 30,
          ),
          style: const TextStyle(
            color: AppColors.whiteColor,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}