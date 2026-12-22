import 'package:flutter/material.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/app_category.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class CategoryWidget extends StatelessWidget {
  final AppCategory category;
  final bool isLeft;
  final VoidCallback? onTap;

  const CategoryWidget({
    super.key,
    required this.category,
    required this.isLeft,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;
    final cardColor = Theme.of(context).splashColor;
    final contentColor = Theme.of(context).scaffoldBackgroundColor;

    return Container(
      clipBehavior: Clip.antiAlias,
      height: 195,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        textDirection: isLeft ? TextDirection.ltr : TextDirection.rtl,
        children: [
          Expanded(
            flex: 5,
            child: Image.asset(
              category.image,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    AppStrings.get(category.id, lang),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      color: contentColor,
                    ),
                  ),
                  InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(360),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(360),
                        color: contentColor.withValues(alpha: 0.5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        textDirection:
                        isLeft ? TextDirection.ltr : TextDirection.rtl,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Text(
                              AppStrings.get('viewAll', lang),
                              style: TextStyle(
                                fontSize: 18,
                                color: cardColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: contentColor,
                            foregroundColor: cardColor,
                            child: Icon(
                              isLeft
                                  ? Icons.arrow_forward_ios_outlined
                                  : Icons.arrow_back_ios_new_outlined,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}