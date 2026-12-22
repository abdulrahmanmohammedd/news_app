import 'package:flutter/material.dart';
import 'package:news_app/core/localization/app_strings.dart';
import 'package:news_app/core/models/app_category.dart';
import 'package:news_app/core/modules/layout/screens/search/search_screen.dart';
import 'package:news_app/core/modules/layout/widgets/category_details_view.dart';
import 'package:news_app/core/modules/layout/widgets/category_widget.dart';
import 'package:news_app/core/modules/layout/widgets/custom_drawer.dart';
import 'package:news_app/core/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class LayoutScreen extends StatefulWidget {
  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  AppCategory? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final lang = Provider.of<AppConfigProvider>(context).appLanguage;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          selectedCategory == null
              ? AppStrings.get('home', lang)
              : AppStrings.get(selectedCategory!.id, lang),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SearchScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.search),
            ),
          ),
        ],
      ),
      drawer: CustomDrawer(
        onGoToHome: () {
          setState(() {
            selectedCategory = null;
          });
        },
      ),
      body: selectedCategory == null
          ? Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.get('goodMorning', lang),
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 24,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) {
                  return CategoryWidget(
                    category: categories[index],
                    isLeft: index % 2 == 0,
                    onTap: () {
                      setState(() {
                        selectedCategory = categories[index];
                      });
                    },
                  );
                },
                separatorBuilder: (context, index) =>
                const SizedBox(height: 16),
                itemCount: categories.length,
              ),
            ),
          ],
        ),
      )
          : CategoryDetailsView(category: selectedCategory!),
    );
  }
}