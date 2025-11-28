import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:practice_app/features/login/bloc/login_event.dart';
import 'package:practice_app/features/login/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final Map<String, String> _validUsers = {
    'kavya@gmail.com': 'kavya',
    'kanna@gmail.com':'kanna',
  };
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      print('object======== $_validUsers');
      emit(LoginLoading());
      await Future.delayed(Duration(seconds: 1));

      if (_validUsers.containsKey(event.email.trim()) &&
          _validUsers[event.email.trim()] == event.password.trim()) {
        print('object========1');
        emit(LoginSucess("Login Success"));
      } else {
        emit(LoginFailure("Invalid email or password"));
      }
    });
  }
}
  
// // auth_bloc.dart
// import 'dart:convert';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:http/http.dart' as http;
// import 'package:login_example/bloc/login_event.dart';
// import 'package:login_example/bloc/login_state.dart';


// class LoginBloc extends Bloc<LoginEvent, LoginState> {
//   LoginBloc() : super(LoginInitial()) {
//     on<LoginSubmitted>((event, emit) async {
//       emit(LoginLoading());
//       try {
//         final response = await http.post(
//           Uri.parse('https://reqres.in/api/login'),
//           body: jsonEncode({
//             'email': event.email,
//             'password': event.password,
//           }),
//           headers: {'Content-Type': 'application/json'},
//         );

//         if (response.statusCode == 200) {
//           final data = jsonDecode(response.body);
//           emit(LoginSucess(data['token']));
//         } else {
//           emit(LoginFailure( 'Login failed'));
//         }
        
//       } catch (e) {
//         emit(LoginFailure('An error occurred: $e'));
//       }
//     });
//   }
// }
