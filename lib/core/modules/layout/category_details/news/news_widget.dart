import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/news/News_response.dart';
import 'package:news_app/core/models/source/source.dart';
import 'package:news_app/core/modules/layout/widgets/main_error_widget.dart';
import 'package:news_app/core/modules/layout/widgets/main_loading_widget.dart';
import 'package:news_app/core/modules/layout/widgets/news_item_widget.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class NewsWidget extends StatefulWidget {
  final Source source;
  const NewsWidget({super.key, required this.source});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late Future<NewsResponse> _newsFuture;

  @override
  void initState() {
    super.initState();
    _newsFuture = ApiManager.getNewsBySourceId(
      sourceId: widget.source.id ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant NewsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source.id != widget.source.id) {
      setState(() {
        _newsFuture = ApiManager.getNewsBySourceId(
          sourceId: widget.source.id ?? '',
        );
      });
    }
  }

  void _retry() {
    setState(() {
      _newsFuture = ApiManager.getNewsBySourceId(
        sourceId: widget.source.id ?? '',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;

    return FutureBuilder<NewsResponse>(
      future: _newsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MainLoadingWidget();
        } else if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: snapshot.error.toString(),
            onTryAgain: _retry,
          );
        } else if (snapshot.data?.status != 'ok') {
          return MainErrorWidget(
            errorMessage: snapshot.data?.message ??
                AppStrings.get('somethingWrong', lang),
            onTryAgain: _retry,
          );
        } else {
          var newsList = snapshot.data?.articles ?? [];
          if (newsList.isEmpty) {
            return Center(
              child: Text(
                AppStrings.get('noNews', lang),
                style: Theme.of(context).textTheme.labelLarge,
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            itemBuilder: (context, index) => NewsItemWidget(
              article: newsList[index],
            ),
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemCount: newsList.length,
          );
        }
      },
    );
  }
}