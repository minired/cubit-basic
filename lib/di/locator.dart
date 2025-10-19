import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import '../data/mock_repository.dart';
import '../data/network/dio_client.dart';
import '../data/network/api_service.dart';
import '../domain/repositories/book_repository_impl.dart';
import '../domain/repositories/book_repository.dart';
import '../domain/navigate_if_valid_usecase.dart';
import '../domain/usecases/get_books_usecase.dart';
import '../domain/usecases/get_book_detail_usecase.dart';
import '../data/datasources/payment_platform_datasource.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // Network
  final dioClient = DioClient();
  sl.registerLazySingleton<Dio>(() => dioClient.dio);
  sl.registerLazySingleton<ApiService>(() => ApiService(sl<Dio>()));

  // Repositories
  sl.registerLazySingleton<MockRepository>(() => MockRepository());
  sl.registerLazySingleton<BookRepository>(
        () => BookRepositoryImpl(sl<ApiService>()),
  );

  // UseCases
  sl.registerFactory<NavigateIfValidUseCase>(
        () => NavigateIfValidUseCase(sl<MockRepository>()),
  );
  sl.registerFactory<GetBooksUseCase>(
        () => GetBooksUseCase(sl<BookRepository>()),
  );
  sl.registerFactory<GetBookDetailUseCase>(
        () => GetBookDetailUseCase(sl<BookRepository>()),
  );
  sl.registerLazySingleton<PaymentPlatformDatasource>(
        () => PaymentPlatformDatasourceImpl(),
  );
}