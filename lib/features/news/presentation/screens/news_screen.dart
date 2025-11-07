import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/common/constants/api_constants.dart';
import 'package:news_app/common/constants/routing_constants.dart';
import 'package:news_app/features/news/presentation/bloc/news_bloc.dart';
import 'package:news_app/features/news/presentation/bloc/news_event.dart';
import 'package:news_app/features/news/presentation/bloc/news_state.dart';
import 'package:news_app/features/news/presentation/widgets/category_chip.dart';
import 'package:news_app/features/news/presentation/widgets/news_item_card.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<NewsBloc>().add(const LoadTopHeadlines());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;

    if (currentScroll >= maxScroll * 0.9) {
      final state = context.read<NewsBloc>().state;
      if (!state.hasReachedMax && state.status != NewsStatus.loadingMore) {
        context.read<NewsBloc>().add(const LoadMoreTopHeadlines());
      }
    }
  }

  void _onSearch(String query) {
    if (query.isEmpty) {
      context.read<NewsBloc>().add(const LoadTopHeadlines());
    } else {
      context.read<NewsBloc>().add(LoadTopHeadlines(query: query));
    }
  }

  void _onCategorySelected(Category? category) {
    _searchController.clear();
    context.read<NewsBloc>().add(LoadTopHeadlines(category: category));
  }

  Future<void> _onRefresh() async {
    context.read<NewsBloc>().add(const RefreshTopHeadlines());
    await context.read<NewsBloc>().stream.firstWhere(
      (state) =>
          state.status == NewsStatus.loaded || state.status == NewsStatus.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          spacing: 8.0,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 19, right: 19, top: 16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Поиск',
                  prefixIcon: const Icon(Icons.search, size: 24),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 20),
                          onPressed: () {
                            _searchController.clear();
                            _onSearch('');
                          },
                        )
                      : null,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                onSubmitted: _onSearch,
              ),
            ),
            BlocBuilder<NewsBloc, NewsState>(
              builder: (context, state) {
                final selectedCategory = state.currentCategory;

                return SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: Category.values
                        .map(
                          (Category category) => CategoryChip(
                            key: ValueKey(category),
                            label: category.name.capitalize(),
                            isSelected: selectedCategory == category,
                            onTap: (Category category) =>
                                _onCategorySelected(category),
                          ),
                        )
                        .toList(),
                  ),
                );
              },
            ),
            Expanded(
              child: BlocBuilder<NewsBloc, NewsState>(
                builder: (context, state) => switch (state.status) {
                  NewsStatus.loading || NewsStatus.initial => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  NewsStatus.error => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          state.failure?.message ?? 'Произошла ошибка',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            context.read<NewsBloc>().add(
                              const RefreshTopHeadlines(),
                            );
                          },
                          child: const Text('Повторить'),
                        ),
                      ],
                    ),
                  ),
                  NewsStatus.loaded =>
                    state.articles.isEmpty
                        ? const Center(child: Text('Новостей не найдено'))
                        : RefreshIndicator(
                            onRefresh: _onRefresh,
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(16),
                              ),
                              child: ListView.builder(
                                controller: _scrollController,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 19,
                                ),
                                itemCount:
                                    state.articles.length +
                                    (state.hasReachedMax ? 0 : 1),
                                itemBuilder: (context, index) {
                                  if (index >= state.articles.length) {
                                    return const Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    );
                                  }

                                  final article = state.articles[index];
                                  return NewsItemCard(
                                    article: article,
                                    onTap: () {
                                      context.pushNamed(
                                        detailsName,
                                        extra: article,
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          ),
                  NewsStatus.loadingMore => const Center(
                    child: CircularProgressIndicator(),
                  ),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on String {
  capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }
}
