import 'package:flutter/material.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/news/Articles.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

class NewsItemWidget extends StatelessWidget {
  final Articles article;
  const NewsItemWidget({super.key, required this.article});

  String _formatPublishedAt(String? publishedAt, String lang) {
    if (publishedAt == null || publishedAt.isEmpty) return '';
    final dateTime = DateTime.tryParse(publishedAt);
    if (dateTime == null) return publishedAt.split('T').first;
    return timeago.format(dateTime, locale: lang);
  }

  void _showArticleBottomSheet(BuildContext context, String lang) {
    final sheetBgColor = Theme.of(context).splashColor;
    final sheetContentColor = Theme.of(context).scaffoldBackgroundColor;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: sheetBgColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  article.urlToImage ?? '',
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 220,
                    color: AppColors.grayColor.withValues(alpha: 0.2),
                    child: const Icon(Icons.broken_image_outlined, size: 50),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                article.content ?? article.description ?? '',
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: sheetContentColor,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: sheetContentColor,
                  foregroundColor: sheetBgColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () async {
                  final urlString = article.url;
                  if (urlString != null && urlString.isNotEmpty) {
                    final uri = Uri.parse(urlString);
                    await launchUrl(uri, mode: LaunchMode.inAppWebView);
                  }
                },
                child: Text(
                  AppStrings.get('viewFullArticle', lang),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;

    return InkWell(
      onTap: () => _showArticleBottomSheet(context, lang),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).splashColor,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                article.urlToImage ?? '',
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const SizedBox(
                    height: 220,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  height: 220,
                  color: AppColors.grayColor.withValues(alpha: 0.2),
                  child: const Icon(
                    Icons.broken_image_outlined,
                    size: 50,
                    color: AppColors.grayColor,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              article.title ?? '',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${AppStrings.get('by', lang)} ${article.author ?? AppStrings.get('unknown', lang)}',                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatPublishedAt(article.publishedAt, lang),
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}