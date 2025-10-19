import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/book_detail_cubit.dart';
import 'cubit/book_detail_state.dart';
import '../../di/locator.dart';
import '../../domain/usecases/get_book_detail_usecase.dart';
import '../../domain/entities/book.dart';

@RoutePage()
class BookDetailPage extends StatelessWidget {
  final String id;

  const BookDetailPage({
    super.key,
    @PathParam('id') required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookDetailCubit(sl<GetBookDetailUseCase>())
        ..loadBookDetail(id),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Book Details'),
        ),
        body: BlocBuilder<BookDetailCubit, BookDetailState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingView(),
              loaded: (book) => _buildLoadedView(context, book),
              error: (code, message) => _buildErrorView(
                context,
                code,
                message,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingView() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('책 정보를 불러오는 중...'),
        ],
      ),
    );
  }

  Widget _buildLoadedView(BuildContext context, Book book) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 책 표지 이미지
          if (book.thumbnailUrl != null)
            Container(
              width: double.infinity,
              height: 300,
              color: Theme.of(context).colorScheme.surfaceVariant,
              child: Image.network(
                book.thumbnailUrl!,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.book,
                  size: 100,
                ),
              ),
            )
          else
            Container(
              width: double.infinity,
              height: 300,
              color: Theme.of(context).colorScheme.surfaceVariant,
              child: const Icon(Icons.book, size: 100),
            ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 제목
                Text(
                  book.title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                // 저자
                if (book.authors.isNotEmpty) ...[
                  Row(
                    children: [
                      Icon(
                        Icons.person,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          book.authors.join(', '),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],

                // 출판사
                if (book.publisher != null) ...[
                  _buildInfoRow(
                    context,
                    Icons.business,
                    '출판사',
                    book.publisher!,
                  ),
                  const SizedBox(height: 8),
                ],

                // 출판일
                if (book.publishedDate != null) ...[
                  _buildInfoRow(
                    context,
                    Icons.calendar_today,
                    '출판일',
                    book.publishedDate!,
                  ),
                  const SizedBox(height: 8),
                ],

                // ID
                _buildInfoRow(
                  context,
                  Icons.tag,
                  'Book ID',
                  book.id,
                ),

                const Divider(height: 32),

                // 설명
                Text(
                  '책 소개',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  book.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      BuildContext context,
      IconData icon,
      String label,
      String value,
      ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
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
              '책 정보를 불러올 수 없습니다',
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
                context.read<BookDetailCubit>().retry(id);
              },
              icon: const Icon(Icons.refresh),
              label: const Text('다시 시도'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                context.router.maybePop();
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('뒤로 가기'),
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