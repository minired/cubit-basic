import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/books_cubit.dart';
import 'cubit/books_state.dart';
import '../../di/locator.dart';
import '../../domain/usecases/get_books_usecase.dart';
import '../../app_router.dart';
import '../../domain/entities/book.dart';
@RoutePage()
class BooksPage extends StatefulWidget {
  const BooksPage({super.key});

  @override
  State<BooksPage> createState() => _BooksPageState();
}

class _BooksPageState extends State<BooksPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocProvider(
      create: (_) => BooksCubit(sl<GetBooksUseCase>()),
      // builder를 사용하여 새로운 context 제공
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Books Search'),
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SearchBar(
                    controller: _searchController,
                    hintText: 'Search books... (e.g., flutter)',
                    leading: const Icon(Icons.search),
                    trailing: [
                      BlocBuilder<BooksCubit, BooksState>(
                        builder: (context, state) {
                          if (_searchController.text.isNotEmpty) {
                            return IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                context.read<BooksCubit>().reset();
                              },
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                    onSubmitted: (value) {
                      // 이제 context.read가 정상 작동합니다!
                      context.read<BooksCubit>().searchBooks(value);
                    },
                  ),
                ),
                Expanded(
                  child: BlocBuilder<BooksCubit, BooksState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () => _buildInitialView(context),
                        loading: () => _buildLoadingView(context),
                        loaded: (books) => _buildLoadedView(context, books),
                        error: (code, message) => _buildErrorView(
                          context,
                          code,
                          message,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInitialView(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.book_outlined,
            size: 80,
            color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            '책을 검색해보세요!',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '예: flutter, react, clean code',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingView(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 16),
          Text(
            '검색 중...',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedView(BuildContext context, List<Book> books) {
    if (books.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              '검색 결과가 없습니다',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '다른 키워드로 검색해보세요',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: book.thumbnailUrl != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                book.thumbnailUrl!,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 50,
                  height: 70,
                  color: Theme.of(context).colorScheme.surfaceVariant,
                  child: const Icon(Icons.book),
                ),
              ),
            )
                : Container(
              width: 50,
              height: 70,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.book),
            ),
            title: Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              book.authors.isNotEmpty
                  ? book.authors.join(', ')
                  : 'Unknown Author',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.router.push(BookDetailRoute(id: book.id));
            },
          ),
        );
      },
    );
  }

  Widget _buildErrorView(BuildContext context, int code, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _getErrorIcon(code),
              size: 80,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 24),
            Text(
              '오류가 발생했습니다',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            if (code > 0) ...[
              const SizedBox(height: 8),
              Text(
                'Error Code: $code',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                if (_searchController.text.isNotEmpty) {
                  context.read<BooksCubit>().searchBooks(
                    _searchController.text,
                  );
                }
              },
              icon: const Icon(Icons.refresh),
              label: const Text('다시 시도'),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getErrorIcon(int code) {
    if (code == 0) {
      return Icons.wifi_off;
    } else if (code >= 400 && code < 500) {
      return Icons.error_outline;
    } else if (code >= 500) {
      return Icons.cloud_off;
    } else {
      return Icons.warning_amber;
    }
  }
}