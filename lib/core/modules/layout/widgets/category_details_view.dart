import 'package:flutter/material.dart';
import 'package:news_app/core/models/app_category.dart';
import 'package:news_app/core/modules/layout/category_details/source/category_details.dart';

class CategoryDetailsView extends StatelessWidget {
  final AppCategory category;

  const CategoryDetailsView({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return CategoryDetails(category: category);
  }
}