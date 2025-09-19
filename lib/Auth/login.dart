import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:recipes_app/Auth/register.dart';
import 'package:recipes_app/Widgets/text_form_field.dart';
import 'package:recipes_app/Views/main-screen.dart';
import 'package:recipes_app/Auth/forget_password.dart';
import 'package:recipes_app/l10n/app_localizations.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            child: Opacity(
              opacity: 0.2,
              child: Image.asset("images/first.jpg", fit: BoxFit.cover),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 100),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(AppLocalizations.of(context)!.login, textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32, color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(height: 15,),
                    CustomTextForm(label: AppLocalizations.of(context)!.email,
                        hint: AppLocalizations.of(context)!.enterEmailHint, preicon: Icons.email,
                      controll: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        vaild: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)!.pleaseEnterEmail;
                        }
                       final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                        if (!emailRegex.hasMatch(value)) {
                          return AppLocalizations.of(context)!.invalidEmail;
                         }
                       return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    CustomTextForm(label: AppLocalizations.of(context)!.password,
                      hint: AppLocalizations.of(context)!.enterPasswordHint, preicon: Icons.lock,
                      controll: _passwordController,
                      obscureText: true,
                      vaild: (value) {
                        if (value == null || value.isEmpty) {
                          return AppLocalizations.of(context)!.pleaseEnterPassword;
                        }
                        if (value.length < 6) {
                          return AppLocalizations.of(context)!.passwordTooShort;
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const ForgetPasswordScreen()),
                              );
                            },
                            child: Text(AppLocalizations.of(context)!.forgetPassword, style: TextStyle(
                                color: Colors.black , fontSize: 15
                            ),)
                        ),
                      ],
                    ),
                      SizedBox(height: 50,),
                      SizedBox(
                        height: 55,width: 170,
                        child: MaterialButton(
                          color: Color(0xFFCB4F12),
                          textColor: Colors.white,
                          elevation: 5,
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              setState(() {
                                _isLoading = true;
                              });

                              try {
                                await FirebaseAuth.instance.signInWithEmailAndPassword(
                                  email: _emailController.text,
                                  password: _passwordController.text,
                                );

                                Navigator.pushReplacement(context,MaterialPageRoute(
                                    builder: (context) => const MainScreen()),
                                );
                              } on FirebaseAuthException catch (e) {
                                setState(() {
                                  _isLoading = false;
                                });

                                // Show appropriate error message
                                if (e.code == 'user-not-found') {
                                  AwesomeDialog(
                                    context: context,
                                    dialogType: DialogType.error,
                                    animType: AnimType.rightSlide,
                                    title: AppLocalizations.of(context)!.loginFailed,
                                    desc: AppLocalizations.of(context)!.userNotFound,
                                    btnOkOnPress: () {},
                                  ).show();
                                } else if (e.code == 'wrong-password') {
                                  AwesomeDialog(
                                    context: context,
                                    dialogType: DialogType.error,
                                    animType: AnimType.rightSlide,
                                    title: AppLocalizations.of(context)!.loginFailed,
                                    desc: AppLocalizations.of(context)!.wrongPassword,
                                    btnOkOnPress: () {},
                                  ).show();
                                } else if (e.code == 'invalid-email') {
                                  AwesomeDialog(
                                    context: context,
                                    dialogType: DialogType.error,
                                    animType: AnimType.rightSlide,
                                    title: AppLocalizations.of(context)!.loginFailed,
                                    desc: AppLocalizations.of(context)!.invalidEmail,
                                    btnOkOnPress: () {},
                                  ).show();
                                } else {
                                  AwesomeDialog(
                                    context: context,
                                    dialogType: DialogType.error,
                                    animType: AnimType.rightSlide,
                                    title: AppLocalizations.of(context)!.loginFailed,
                                    desc: 'An error occurred. Please try again.',
                                    btnOkOnPress: () {},
                                  ).show();
                                }
                              } catch (e) {
                                setState(() {
                                  _isLoading = false;
                                });

                                AwesomeDialog(
                                  context: context,
                                  dialogType: DialogType.error,
                                  animType: AnimType.rightSlide,
                                  title: AppLocalizations.of(context)!.loginFailed,
                                  desc: AppLocalizations.of(context)!.unexpectedError,
                                  btnOkOnPress: () {},
                                ).show();
                              }
                            }
                          },
                          shape: OutlineInputBorder(
                            borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(20)
                          ),
                          child: Text(AppLocalizations.of(context)!.login , style: TextStyle(
                            fontSize: 20
                          ),),
                        ),
                      ),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(AppLocalizations.of(context)!.dontHaveAccount, style: TextStyle(
                            fontSize: 16, color: Colors.black
                        ),),
                        TextButton(
                            onPressed: (){
                              Navigator.push(context, MaterialPageRoute(
                                  builder: (context)=> RegisterScreen())
                              );
                            },
                            child: Text(AppLocalizations.of(context)!.register, style: TextStyle(
                                color: Color(0xFFCB4F12) , fontSize: 15
                            ),)
                        ),
                      ],
                    ),
                 ]
              )
              ),
              )
             )
    ],
    ),
    );
  }
}

