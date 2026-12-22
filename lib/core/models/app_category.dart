class AppCategory {
  String id;
  String name;
  String image;

  AppCategory({required this.id, required this.name, required this.image});
}

List<AppCategory> categories = [
  AppCategory(id: 'general', name: 'General', image: 'assets/images/Rectangle 1.png'),
  AppCategory(id: 'business', name: 'Business', image: 'assets/images/business.png'),
  AppCategory(id: 'sports', name: 'Sports', image: 'assets/images/sports.png'),
  AppCategory(id: 'technology', name: 'Technology', image: 'assets/images/technology.png'),
  AppCategory(id: 'entertainment', name: 'Entertainment', image: 'assets/images/entertainment.png'),
  AppCategory(id: 'health', name: 'Health', image: 'assets/images/health.png'),
  AppCategory(id: 'science', name: 'Science', image: 'assets/images/science.png'),
];