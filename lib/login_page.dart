import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/home_Screen.dart';
import 'package:sign_up_log_in_product_detail/login/cubit/login_cubit.dart';
import 'package:sign_up_log_in_product_detail/login/cubit/login_state.dart';
import 'package:sign_up_log_in_product_detail/sign_up.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => LoginCubit(), child: const _LoginPage());
  }
}

class _LoginPage extends StatefulWidget {
  const _LoginPage({super.key});

  @override
  State<_LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<_LoginPage> {
  final _userController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _userController.addListener(_onInputChanged);
    _passwordController.addListener(_onInputChanged);
  }

  void _onInputChanged() {
    context.read<LoginCubit>().validateFields(
      email: _userController.text,
      password: _passwordController.text,
    );
  }

  void _onTapSignUp() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (context) => SignUp()),
    );
    if (mounted) {
      context.read<LoginCubit>().handleSignUpResult(result);
    }
  }

  @override
  void dispose() {
    _userController.removeListener(_onInputChanged);
    _passwordController.removeListener(_onInputChanged);
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => HomeScreen()),
            );
          }
          if (state.status == LoginStatus.failure) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(
                  content: Text('Email hoặc mật khẩu không đúng!'),
                ),
              );
          }
        },

        child: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            return Container(
              padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
              constraints: const BoxConstraints.expand(),
              color: const Color.fromRGBO(252, 252, 252, 1),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(0, 100, 0, 75),
                        child: SvgPicture.asset('assets/images/logo.svg'),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 0, 5),
                      child: Text(
                        "Log in",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                          fontSize: 25,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 0, 40),
                      child: Text(
                        "Enter your emails and password",
                        style: TextStyle(
                          fontWeight: FontWeight.w200,
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                      child: TextField(
                        controller: _userController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: "Email",
                          errorText: state.emailError,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                      child: Stack(
                        alignment: AlignmentDirectional.centerEnd,
                        children: <Widget>[
                          TextField(
                            controller: _passwordController,
                            obscureText: !state.showPassword,
                            decoration: InputDecoration(
                              labelText: "Password",
                              errorText: state.passwordError,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => context
                                .read<LoginCubit>()
                                .togglePasswordVisibility(),
                            child: Image.asset(
                              state.showPassword
                                  ? 'assets/images/show.png'
                                  : 'assets/images/hide.png',
                              width: 27,
                              height: 27,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.fromLTRB(0, 0, 0, 30),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),

                    if (state.status == LoginStatus.loading)
                      const Padding(
                        padding: EdgeInsets.only(bottom: 20.0),
                        child: SizedBox(
                          height: 65,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                        child: SizedBox(
                          width: double.infinity,
                          height: 65,
                          child: ElevatedButton(
                            onPressed: state.isButtonEnabled
                                ? () =>
                                      context.read<LoginCubit>().performLogin()
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: state.isButtonEnabled
                                  ? const Color.fromARGB(255, 76, 185, 79)
                                  : Colors.grey,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: const Text(
                              "Log In",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 40),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            state.promptText,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          GestureDetector(
                            onTap: _onTapSignUp,
                            child: Text(
                              state.signUpText,
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
