import 'package:retrofit/retrofit.dart';

extension HttpResponseExtension on HttpResponse {
  bool get isSuccessful {
    return response.statusCode != null &&
        response.statusCode! >= 200 &&
        response.statusCode! < 300;
  }
}
