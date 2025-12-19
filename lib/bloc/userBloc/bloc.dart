import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskmanager/data/Authentications/google_signin.dart';
import 'package:taskmanager/bloc/userBloc/events.dart';
import 'package:taskmanager/bloc/userBloc/states.dart';

class LoginSignUpBloc extends Bloc<UserEvents, UserStates> {
  LoginSignUpBloc() : super(InitialState()) {
    on<LoginSignupEvent>((event, emit) {
      emit(EnableGoogleSignin());
    });

    on<GoogleSigning>((event, emit) async {
      if (event.loading == true) {
        emit(Userloading(true));
        try {
          UserCredential? user = await Auth.googleSignin();
          if (user != null && user.user != null) {
            print("Sign-in completed successfully, user: ${user.user!.email}");
            // Small delay to ensure auth state is updated
            await Future.delayed(const Duration(milliseconds: 100));
            emit(Userloading(false));
          } else {
            print("Sign-in returned null user");
            emit(Userloading(false));
          }
          // Note: Navigation is handled by the BlocListener in the UI
        } catch (e) {
          print("Bloc error during Google Signing: $e");
          emit(Userloading(false));
        }
      } else {
        emit(Userloading(false));
      }
    });

    on<Logout>((event, emit) {
      if (event.isLogout == false) {
        
        Auth.GoogleLogout();
        
        event.isLogout = true;
        emit(Userloading(event.isLogout));
      } else {
        emit(Userloading(event.isLogout));
      }
    });
  }
}
