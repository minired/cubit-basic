import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/book_dto.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @GET('/volumes')
  Future<BooksResponse> getBooks(
      @Query('q') String query,
      @Query('maxResults') int maxResults,
      @Query('startIndex') int startIndex,
      );

  @GET('/volumes/{id}')
  Future<BookDto> getBookById(@Path('id') String id);
}