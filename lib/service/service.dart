import 'package:drawify/data/models/auth_response_dto.dart';
import 'package:drawify/data/models/guest_login_response.dart';
import 'package:drawify/data/models/signup_response.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../data/models/room_response_dto.dart';

part 'service.g.dart';

@RestApi()
abstract class Service {
  factory Service(Dio dio, {String baseUrl}) = _Service;

  @POST('/auth/google-login')
  Future<HttpResponse<AuthResponseDto>> googleLogin(
    @Body() Map<String, dynamic> body,
  );

  @POST('/login')
  Future<HttpResponse<AuthResponseDto>> login(
    @Body() Map<String, dynamic> body,
  );

  @POST('/guest-login')
  Future<HttpResponse<GuestLoginResponseDto>> guestLogin(
    @Body() Map<String, dynamic> body,
  );

  @POST('/signup')
  Future<HttpResponse<SignupResponseDto>> signup(
    @Body() Map<String, dynamic> body,
  );
  @GET('/rooms')
  Future<HttpResponse<RoomListResponseDto>> getRooms();

  @GET('/rooms/{id}')
  Future<HttpResponse<RoomDto>> getRoomById(@Path('id') String id);

  @POST('/rooms')
  Future<HttpResponse<RoomDto>> createRoom(@Body() Map<String, dynamic> body);

  @POST('/rooms/join')
  Future<HttpResponse<void>> joinRoom(@Body() Map<String, dynamic> body);
}
