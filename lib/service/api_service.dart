import 'package:dio/dio.dart';

class ApiService{
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.5:3000/',
      headers:  {'Content-Type': 'application/json'},
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
      sendTimeout: Duration(seconds: 10),
    ),
  );
  /*postData start here*/
static Future<Response> postData({required String endpoint,required Map<String,dynamic> data}) async {
try{
  Response response = await _dio.post(endpoint,data: data);
  switch(response.statusCode){
    case 200:
    case 201:
    return response;
    case 400:
      throw Exception('Bad Request: ${response.data}');
    case 401:
      throw Exception('Unauthorized: ${response.data}');
    case 403:
      throw Exception('Forbidden: ${response.data}');
    case 404:
      throw Exception('Not Found: ${response.data}');
    case 500:
      throw Exception('Internal Server Error: ${response.data}');
    case 503:
      throw Exception('Service Unavailable: ${response.data}');

    default:
      throw Exception(
          'Unexpected status code: ${response.statusCode} - ${response.data}');
  }

}on DioError catch(e){
  throw Exception('POST failed: ${e.response?.data ?? e.message}');
}
    catch(e){
      throw Exception('POST failed: $e');
    }
  }
/*postData end here*/
}