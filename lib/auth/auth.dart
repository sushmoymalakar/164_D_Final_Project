import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase
      .instance
      .client; //for sending request to the databse for logout login

  //sign in
  Future<AuthResponse> signIN(String Email, String Password) async {
    return await _supabase.auth.signInWithPassword(
      email: Email,
      password: Password,
    );
  }

  // singup

  Future<AuthResponse> signup(String Email, String Password) async {
    return await _supabase.auth.signUp(email: Email, password: Password);
  }

  //signOut
  Future<void> signOut() async {
    return _supabase.auth.signOut();
  }





  String? currentEmail(){
    final session= _supabase.auth.currentSession;
  }
}
