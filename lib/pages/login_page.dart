import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:votacionesappg15/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    bool _isLoading = false;
    String? _errorMessage;

    Future<void> _signInWithGoogle() async {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      try {
        await AuthService.instance.signInWithGoogle();
      } on FirebaseAuthException catch (error) {
        print(error);
      } on GoogleSignInException catch (error) {
        print(error);
      } catch (e) {
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                _isLoading ? null : _signInWithGoogle();
              },
              child: Text(
                _isLoading ? "Ingresando....." : "Iniciar con google",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
