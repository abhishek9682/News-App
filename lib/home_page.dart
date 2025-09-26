import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/news_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final ApiService _apiService = ApiService();
  late TabController _tabController;
  String _searchQuery = "";
  List<dynamic> _articles = [];

  final List<String> categories = [
    "general",
    "business",
    "entertainment",
    "health",
    "science",
    "sports",
    "technology",
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
    _fetchArticles();
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _fetchArticles();
      }
    });
  }

  Future<void> _fetchArticles() async {
    final category = categories[_tabController.index];
    final articles = await _apiService.fetchNews(category: category, query: _searchQuery);
    setState(() {
      _articles = articles;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("News App"),
        backgroundColor: Colors.orangeAccent,
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: categories.map((c) => Tab(text: c.toUpperCase())).toList(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search news...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onSubmitted: (value) {
                setState(() {
                  _searchQuery = value;
                });
                _fetchArticles();
              },
            ),
          ),
          
          Expanded(
            child: _articles.isEmpty
                ? const Center(
                child: CircularProgressIndicator())
                : RefreshIndicator(
                onRefresh: _fetchArticles,
                child: ListView.builder(
                itemCount: _articles.length,
                itemBuilder: (context, index) {
                  return NewsCard(article: _articles[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
