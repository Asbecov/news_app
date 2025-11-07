import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/common/constants/routing_constants.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_event.dart';
import 'package:news_app/features/favorites/presentation/bloc/favorites_state.dart';
import 'package:news_app/features/news/presentation/widgets/news_item_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FavoritesBloc>().add(const LoadFavorites());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Избранное',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) => switch (state.status) {
          FavoritesStatus.loading || FavoritesStatus.initial => const Center(
            child: CircularProgressIndicator(),
          ),
          FavoritesStatus.error => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  state.failure?.message ?? 'Произошла ошибка',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    context.read<FavoritesBloc>().add(const LoadFavorites());
                  },
                  child: const Text('Повторить'),
                ),
              ],
            ),
          ),
          FavoritesStatus.loaded when state.favorites.isEmpty => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star_border, size: 80, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'Нет избранных новостей',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                Text(
                  'Добавляйте интересные статьи в избранное',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          FavoritesStatus.loaded => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.favorites.length,
            itemBuilder: (context, index) {
              final article = state.favorites[index];
              return Dismissible(
                key: Key(article.url),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.red,
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
                onDismissed: (direction) {
                  context.read<FavoritesBloc>().add(
                    RemoveFavoriteEvent(article.url),
                  );

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Удалено из избранного'),
                      action: SnackBarAction(
                        label: 'Отменить',
                        onPressed: () {
                          context.read<FavoritesBloc>().add(
                            AddFavoriteEvent(article),
                          );
                        },
                      ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Expanded(
                      child: NewsItemCard(
                        article: article,
                        onTap: () {
                          context.pushNamed(detailsName, extra: article);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(Icons.star, color: Colors.amber[700], size: 28),
                  ],
                ),
              );
            },
          ),
        },
      ),
    );
  }
}
