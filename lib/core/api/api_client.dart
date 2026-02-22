import 'package:chopper/chopper.dart';

import '../../features/home/data/post_api_service.dart';

ChopperClient createApiClient({String baseUrl = 'https://jsonplaceholder.typicode.com'}) {
  return ChopperClient(
    baseUrl: Uri.parse(baseUrl),
    services: [
      PostApiService.create(),
    ],
    interceptors: [
      HttpLoggingInterceptor(),
      const HeadersInterceptor({
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      }),
    ],
    converter: const JsonConverter(),
    errorConverter: const JsonConverter(),
  );
}
