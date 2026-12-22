import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/app_category.dart';
import 'package:news_app/core/models/source/Source_response.dart';
import 'package:news_app/core/modules/layout/category_details/news/news_widget.dart';
import 'package:news_app/core/modules/layout/widgets/main_error_widget.dart';
import 'package:news_app/core/modules/layout/widgets/main_loading_widget.dart';
import 'package:provider/provider.dart';
import 'package:news_app/core/providers/app_config_provider.dart';

class CategoryDetails extends StatefulWidget {
  final AppCategory category;
  const CategoryDetails({super.key, required this.category});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late Future<SourceResponse> _sourcesFuture;

  @override
  void initState() {
    super.initState();
    _sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
  }

  @override
  void didUpdateWidget(covariant CategoryDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.category.id != widget.category.id) {
      setState(() {
        _sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
      });
    }
  }

  void _retry() {
    setState(() {
      _sourcesFuture = ApiManager.getSources(categoryId: widget.category.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;
    final tabColor = Theme.of(context).splashColor;

    return FutureBuilder<SourceResponse>(
      future: _sourcesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const MainLoadingWidget();
        } else if (snapshot.hasError) {
          return MainErrorWidget(
            errorMessage: AppStrings.get('somethingWrong', lang),
            onTryAgain: _retry,
          );
        } else if (snapshot.data?.status != 'ok') {
          return MainErrorWidget(
            errorMessage: snapshot.data?.message ??
                AppStrings.get('somethingWrong', lang),
            onTryAgain: _retry,
          );
        } else {
          var sourcesList = snapshot.data?.sources ?? [];
          if (sourcesList.isEmpty) {
            return Center(
              child: Text(
                AppStrings.get('noSources', lang),
                style: Theme.of(context).textTheme.labelLarge,
              ),
            );
          }
          return DefaultTabController(
            length: sourcesList.length,
            child: Column(
              children: [
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  dividerColor: Colors.transparent,
                  indicatorColor: tabColor,
                  indicatorWeight: 3,
                  labelColor: tabColor,
                  unselectedLabelColor: tabColor.withValues(alpha: 0.7),
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                  ),
                  tabs: sourcesList
                      .map((source) => Tab(text: source.name ?? ''))
                      .toList(),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: TabBarView(
                    children: sourcesList
                        .map((source) => NewsWidget(source: source))
                        .toList(),
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}