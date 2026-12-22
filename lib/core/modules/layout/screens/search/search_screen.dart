import 'dart:async';
import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/news/News_response.dart';
import 'package:news_app/core/modules/layout/widgets/main_error_widget.dart';
import 'package:news_app/core/modules/layout/widgets/main_loading_widget.dart';
import 'package:news_app/core/modules/layout/widgets/news_item_widget.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:news_app/core/theme/app_colors.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Future<NewsResponse>? _searchFuture;
  Timer? _debounce;

  void _onSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      setState(() => _searchFuture = null);
      return;
    }
    setState(() {
      _searchFuture = ApiManager.searchNews(query: trimmed);
    });
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _onSearch(query);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;
    final iconColor = Theme.of(context).splashColor;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                style: Theme.of(context).textTheme.labelLarge,
                textInputAction: TextInputAction.search,
                onSubmitted: (value) {
                  _debounce?.cancel();
                  _onSearch(value);
                },
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: AppStrings.get('search', lang),
                  hintStyle: Theme.of(context).textTheme.labelMedium,
                  prefixIcon: Icon(Icons.search, color: iconColor),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.close, color: iconColor),
                    onPressed: () {
                      _debounce?.cancel();
                      _searchController.clear();
                      _onSearch('');
                    },
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: iconColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: iconColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _searchFuture == null
                    ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        size: 64,
                        color: AppColors.grayColor.withValues(alpha: 0.5),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppStrings.get('typeToSearch', lang),
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ],
                  ),
                )
                    : FutureBuilder<NewsResponse>(
                  future: _searchFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const MainLoadingWidget();
                    } else if (snapshot.hasError) {
                      return MainErrorWidget(
                        errorMessage:
                        AppStrings.get('somethingWrong', lang),
                        onTryAgain: () =>
                            _onSearch(_searchController.text),
                      );
                    } else if (snapshot.data?.status != 'ok') {
                      return MainErrorWidget(
                        errorMessage: snapshot.data?.message ??
                            AppStrings.get('somethingWrong', lang),
                        onTryAgain: () =>
                            _onSearch(_searchController.text),
                      );
                    }
                    var newsList = snapshot.data?.articles ?? [];
                    if (newsList.isEmpty) {
                      return Center(
                        child: Text(
                          AppStrings.get('noResults', lang),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      );
                    }
                    return ListView.separated(
                      itemCount: newsList.length,
                      separatorBuilder: (_, __) =>
                      const SizedBox(height: 16),
                      itemBuilder: (context, index) =>
                          NewsItemWidget(article: newsList[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}