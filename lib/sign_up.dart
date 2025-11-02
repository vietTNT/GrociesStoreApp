import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/login_page.dart';
import 'package:sign_up_log_in_product_detail/signUp/cubit/signUp_cubit.dart';
import 'package:sign_up_log_in_product_detail/signUp/cubit/signUp_state.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignUpCubit(),
      child: const _SignUpForm(),
    );
  }
}

class _SignUpForm extends StatefulWidget {
  const _SignUpForm({super.key});

  @override
  State<_SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<_SignUpForm> {
  final TextEditingController _firstName = TextEditingController();
  final TextEditingController _lastName = TextEditingController();
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _showPass = false;

  @override
  void initState() {
    super.initState();
    _email.addListener(_onInputChange);
    _password.addListener(_onInputChange);
    _userName.addListener(_onInputChange);
    _firstName.addListener(_onInputChange);
    _lastName.addListener(_onInputChange);
  }

  void _onInputChange() {
    context.read<SignUpCubit>().emailChanged(_email.text);
    context.read<SignUpCubit>().passwordChanged(_password.text);
    context.read<SignUpCubit>().userNameChanged(_userName.text);
    context.read<SignUpCubit>().firstNameChanged(_firstName.text);
    context.read<SignUpCubit>().lastNameChanged(_lastName.text);
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _userName.dispose();
    _firstName.dispose();
    _lastName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state.isSignUpSuccess) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Đăng ký thành công"),
              content: const Text("Bạn có thể đăng nhập ngay bây giờ."),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        } else if (state.generalError.isNotEmpty) {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Đăng ký thất bại"),
              content: Text(state.generalError),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("OK"),
                ),
              ],
            ),
          );
        }
      },
      child: Scaffold(
        body: BlocBuilder<SignUpCubit, SignUpState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(30, 0, 30, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 70, 0, 40),
                      child: SvgPicture.asset('assets/images/logo.svg'),
                    ),
                  ),
                  const Text(
                    "Sign Up",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 30,
                    ),
                  ),
                  const Text(
                    "Enter your credentials to continue",
                    style: TextStyle(
                      fontWeight: FontWeight.w200,
                      color: Colors.grey,
                      fontSize: 17,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // First name
                  TextField(
                    controller: _firstName,
                    onChanged: context.read<SignUpCubit>().validateFirstname,
                    decoration: InputDecoration(
                      labelText: "First Name",
                      errorText: state.errorFirstname.isNotEmpty
                          ? state.errorFirstname
                          : null,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Last name
                  TextField(
                    controller: _lastName,
                    onChanged: context.read<SignUpCubit>().validateLastname,
                    decoration: InputDecoration(
                      labelText: "Last Name",
                      errorText: state.errorLastname.isNotEmpty
                          ? state.errorLastname
                          : null,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Username
                  TextField(
                    controller: _userName,
                    onChanged: context.read<SignUpCubit>().validateUsername,
                    decoration: InputDecoration(
                      labelText: "Username",
                      errorText: state.errorUsername.isNotEmpty
                          ? state.errorUsername
                          : null,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Email
                  TextField(
                    controller: _email,
                    onChanged: context.read<SignUpCubit>().validateEmail,
                    decoration: InputDecoration(
                      labelText: "Email",
                      errorText: state.errorEmail.isNotEmpty
                          ? state.errorEmail
                          : null,
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Password
                  Stack(
                    alignment: AlignmentDirectional.centerEnd,
                    children: [
                      TextField(
                        controller: _password,
                        obscureText: !_showPass,
                        onChanged: context.read<SignUpCubit>().validatePassword,
                        decoration: InputDecoration(
                          labelText: "Password",
                          errorText: state.errorPassword.isNotEmpty
                              ? state.errorPassword
                              : null,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => setState(() {
                          _showPass = !_showPass;
                        }),
                        child: Image.asset(
                          _showPass
                              ? 'assets/images/show.png'
                              : 'assets/images/hide.png',
                          width: 27,
                          height: 27,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: state.isLoading
                          ? null
                          : () => context.read<SignUpCubit>().signUp(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 76, 185, 79),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: state.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account?"),
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Sign in",
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
