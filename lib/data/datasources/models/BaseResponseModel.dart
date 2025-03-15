abstract class BaseResponseModel<T> {
  final T result;

  BaseResponseModel(this.result);

  factory BaseResponseModel.fromJson(
      Map<String, dynamic> json,
      T Function(Map<String, dynamic>) fromJsonT
      ) {
    return _BaseResponseModelImpl<T>(fromJsonT(json['result']));
  }
}

class _BaseResponseModelImpl<T> extends BaseResponseModel<T> {
  _BaseResponseModelImpl(super.result);
}
