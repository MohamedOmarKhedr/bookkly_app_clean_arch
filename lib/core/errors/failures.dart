import 'package:dio/dio.dart';

abstract class Failure {
  
final String errMessage;

  const Failure(this.errMessage);
}

final class ServerFailure extends Failure {
  ServerFailure(super.errMessage);
  factory ServerFailure.fromDioError(DioException dioError){
    switch(dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection timeout with Api server');
      case DioExceptionType.sendTimeout:
        return ServerFailure('Sent timeout with Api server');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('Receive timeout with Api server');
      case DioExceptionType.badCertificate:
        return ServerFailure('Bad certificate with Api server');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(dioError.response!.statusCode!, dioError.response!.data);
      case DioExceptionType.cancel:
        return ServerFailure('Request to Api server was canceled');
      case DioExceptionType.connectionError:
        return ServerFailure('No internet connection');
      case DioExceptionType.unknown:
        return ServerFailure('Unknown error, please try again later');
    }
  }

  factory ServerFailure.fromResponse(int statusCode,dynamic response){
    if(statusCode == 400 || statusCode == 401 || statusCode == 403){
      return ServerFailure(response['error']['message']);
    } 
    else if (statusCode == 404){
      return ServerFailure('Url is wrong, please try again later');   
    }
    else if (statusCode == 500){
      return ServerFailure('Internal server error, please try again later');   
    }
    else if (statusCode == 502){
      return ServerFailure('Bad gateway, please try again later');   
    } else if (statusCode == 503){
      return ServerFailure('Service unavailable, please try again later');   
    } else if (statusCode == 504){
      return ServerFailure('Gateway timeout, please try again later');   
    } else if (statusCode == 505){
      return ServerFailure('Http version not supported, please try again later');   
    } else {
      return ServerFailure('Opps there was an error, please try again later');
    }
    
}
}

final class OfflineFailure extends Failure {
  OfflineFailure(super.errMessage);
}
