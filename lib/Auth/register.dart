import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:recipes_app/Auth/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Views/main-screen.dart';
import '../Widgets/text_form_field.dart';
import '../l10n/app_localizations.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmpasswordController = TextEditingController();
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
                          Text(AppLocalizations.of(context)!.register, textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 32, color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 24),
                          CustomTextForm(label: AppLocalizations.of(context)!.name,
                            hint: AppLocalizations.of(context)!.enterFullName, preicon: Icons.person,
                            controll: _nameController, keyboardType: TextInputType.name,
                            obscureText: false,
                            vaild: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)!.pleaseEnterName;
                              }
                              return null;
                            },
                          ),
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
                          CustomTextForm(label: AppLocalizations.of(context)!.phone,
                            hint: AppLocalizations.of(context)!.enterPhone, preicon: Icons.phone,
                            controll: _phoneController,
                            keyboardType: TextInputType.number,
                            vaild: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)!.pleaseEnterPhone;
                              }
                              if (value.length < 11) {
                                return AppLocalizations.of(context)!.invalidPhone;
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
                          CustomTextForm(
                            label: AppLocalizations.of(context)!.confirmPassword,
                            hint: AppLocalizations.of(context)!.enterPasswordHint,
                            preicon: Icons.lock,
                            controll: _confirmpasswordController,
                            obscureText: true,
                            vaild: (value) {
                              if (value == null || value.isEmpty) {
                                return AppLocalizations.of(context)!.pleaseConfirmPassword;
                              }
                              if (value != _passwordController.text) {
                                return AppLocalizations.of(context)!.passwordsDoNotMatch;
                              }
                              return null;
                            },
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
                                  setState(() => _isLoading = true);

                                  try {
                                    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                                      email: _emailController.text.trim(),
                                      password: _passwordController.text.trim(),
                                    );

                                    // store data
                                    final prefs = await SharedPreferences.getInstance();
                                    await prefs.setString('fullName', _nameController.text);
                                    await prefs.setString('email', _emailController.text.trim());
                                    await prefs.setString('phone', _phoneController.text);

                                    // move to main screen
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => const MainScreen()),
                                    );
                                  } on FirebaseAuthException catch (e) {
                                    if (e.code == 'weak-password') {
                                      AwesomeDialog(
                                        context: context,
                                        dialogType: DialogType.error,
                                        animType: AnimType.rightSlide,
                                        title: AppLocalizations.of(context)!.error,
                                        desc: AppLocalizations.of(context)!.weakPassword,
                                      ).show();
                                    } else if (e.code == 'email-already-in-use') {
                                      AwesomeDialog(
                                        context: context,
                                        dialogType: DialogType.error,
                                        animType: AnimType.rightSlide,
                                        title: AppLocalizations.of(context)!.error,
                                        desc: AppLocalizations.of(context)!.emailInUse,
                                      ).show();
                                    }
                                  } catch (e) {
                                    print(e);
                                  } finally {
                                    setState(() => _isLoading = false);
                                  }
                                }
                              },

                              shape: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(20)
                              ),
                              child: Text(AppLocalizations.of(context)!.register, style: TextStyle(
                                  fontSize: 20
                              ),),
                            ),
                          ),
                          SizedBox(height: 15,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(AppLocalizations.of(context)!.alreadyHaveAccount, style: TextStyle(
                                  fontSize: 16, color: Colors.black
                              ),),
                              TextButton(
                                  onPressed: (){
                                    Navigator.push(context, MaterialPageRoute(
                                        builder: (context)=> LoginScreen())
                                    );
                                  },
                                  child: Text(AppLocalizations.of(context)!.login, style: TextStyle(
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


