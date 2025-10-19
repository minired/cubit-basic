import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/favorites_cubit.dart';
import 'cubit/favorites_state.dart';
import '../../di/locator.dart';
import '../../data/mock_repository.dart';
import '../../app_router.dart';

@RoutePage()
class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  void _showSnack(BuildContext context, String message, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider(
      create: (_) => FavoritesCubit(sl<MockRepository>()),
      child: BlocListener<FavoritesCubit, FavoritesState>(
        // 결제 화면과 동일: 로딩 → 로딩 해제 시점에만 후처리
        listenWhen: (prev, curr) => prev.isLoading && !curr.isLoading,
        listener: (context, state) {
          if (state.resultMessage.contains('추가됨')) {
            _showSnack(context, '즐겨찾기에 추가되었습니다', isError: false);
          } else if (state.resultMessage.contains('제거됨')) {
            _showSnack(context, '즐겨찾기에서 제거되었습니다', isError: false);
          } else if (state.resultMessage.contains('실패')) {
            _showSnack(context, '처리에 실패했습니다', isError: true);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Favorites'),
            elevation: 2,
          ),
          body: BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, state) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    // 결과/상태 카드
                    Card(
                      color: Colors.grey[100],
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '상태',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(state.resultMessage),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Available Items
                    const Text(
                      'Available Items',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: state.allItems.map((item) {
                        final isFav = state.favoriteIds.contains(item.id);
                        return FilterChip(
                          label: Text(item.id),
                          selected: isFav,
                          showCheckmark: false,
                          avatarBorder: const CircleBorder(side: BorderSide.none),
                          avatar: state.isLoading
                              ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                              : Icon(
                            isFav ? Icons.favorite : Icons.favorite_border,
                            size: 18,
                            color: isFav ? Colors.red : null,
                          ),
                          onSelected: state.isLoading
                              ? null
                              : (_) => context.read<FavoritesCubit>().toggle(item.id),
                        );
                      }).toList(),
                    ),

                    const Divider(height: 32),

                    // Favorite Items
                    const Text(
                      'Favorite Items',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    if (state.favoriteItems.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            children: [
                              Icon(
                                Icons.favorite_border,
                                size: 64,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'No favorites yet',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      ...state.favoriteItems.map((item) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading:
                            const Icon(Icons.favorite, color: Colors.red),
                            title: Text(item.title),
                            subtitle: Text(item.id),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              context.router.push(DetailRoute(id: item.id));
                            },
                          ),
                        );
                      }).toList(),

                    const SizedBox(height: 16),

                    // 모드 안내 카드 (결제 화면과 동일 톤)
                    Card(
                      color: state.isTestMode ? Colors.orange : Colors.blue,
                      child: const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Text(
                          // 간단 안내 텍스트
                          '토글 시 약간의 지연으로 UX를 재현합니다',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
