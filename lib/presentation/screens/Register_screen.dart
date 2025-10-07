import 'package:ewan_mobile_app/core/theme/app_theme.dart';
import 'package:ewan_mobile_app/presentation/screens/OtpConfirmScreen.dart';
import 'package:ewan_mobile_app/presentation/widgets/GenderFieldWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/LoginRegisterButton.dart';
import 'package:ewan_mobile_app/presentation/widgets/NationalityFieldWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/PhoneNumberFieldWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/TextFieldWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/auth_provider.dart';
import 'home/home_screen.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _emailController = TextEditingController();
  final _first_nameController = TextEditingController();
  final _last_nameController = TextEditingController();
  final _phoneController = TextEditingController();

  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


String _selectedCode = '+966';
String _selectedNationality =  "Saudi Arabia";
String _selectedGender = 'male';

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final theme = Theme.of(context);
    

    return Scaffold(
      resizeToAvoidBottomInset: true,
     
      body: SafeArea(
        child: Stack(
          children: [
            // background balls
            BallsWidget(
              size: 100,
              alignment: const Alignment(1.2, 0.2),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 100,
              alignment: const Alignment(-1.2, 0.9),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),
            BallsWidget(
              size: 50,
              alignment: const Alignment(-1.1, -0.9),
              opacity: 0.5,
              color: Theme.of(context).primaryColor,
            ),

            // scrollable content
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Container(
                  
                    
                    
                    alignment: Alignment.bottomCenter,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Logo
                       
                    
                        // Illustration
                    
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                             Expanded(
                               child: TextFieldWidget(
                                                     label: "الاسم الاول",
                                                     controller: _first_nameController,
                                                     keyboardType: TextInputType.text,
                                                     prefixIcon: Icons.person,
                                                     validator: (value) =>
                                  value != null 
                                      ? null
                                      : "Enter a valid name",
                                                   ),
                             ),
                            const SizedBox(width: 5),
                          Expanded(
                            child: TextFieldWidget(
                              label: "الاسم الاخير",
                              controller: _last_nameController,
                              keyboardType: TextInputType.text,
                              prefixIcon: Icons.person_2,
                              validator: (value) =>
                                  value != null 
                                      ? null
                                      : "Enter a valid name",
                            ),
                          ),
                          ],
                        ),
                      ),
                    
                        // Email field
                      
                        const SizedBox(height: 16),
                        TextFieldWidget(
                          label: "البريد الالكتروني",
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          prefixIcon: Icons.email,
                          validator: (value) =>
                              value != null && value.contains("@")
                                  ? null
                                  : "Enter a valid email",
                        ),
                        const SizedBox(height: 16),
                    
                        PhoneNumberFieldWidget(
                          controller: _phoneController, 
                          selectedCode: _selectedCode, 
                          validator: (value) {
                            if (value == null || value.isEmpty ) {
                              return 'Please enter your phone number';
                            }
                            if(value.length > 9){
                              return 'maximum 9 digits';
                            }
                            return null;
                          },
                          onCodeChanged: (code){
                            setState(() {
                              _selectedCode = code;
                            });
                          }),
                    
                        // Password field
                        const SizedBox(height: 16),
                    
                    
                        NationalityFieldWidget(
                          selectedNationality: _selectedNationality, 
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please select Nationality';
                            }
                            return null;
                          },
                          onChanged: (n){
                            setState(() {
                              _selectedNationality = n!;
                            });
                          }
                          ),
                    
                          const SizedBox(height: 20),
                        GenderFieldWidget(
                          selectedGender: _selectedGender,
                          validator: (value){
                            if (value == null || value.isEmpty) {
                              return 'Please select Grender';
                            }
                            return null;
                          },
                          onChanged: (value) {
                            setState(() => _selectedGender = value!);
                          },
                        ),

                        // terms and conditions agreement
                       Wrap(
                          alignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 0, // horizontal space between items
                          runSpacing: 0, // vertical space between lines
                          children: [
                            Checkbox(
                              value: true,
                              onChanged: (value) {},
                              activeColor: theme.primaryColor,
                            ),
                            const Text(
                              "I agree to the",
                              style: TextStyle(fontSize: 16,
                              color: Colors.black
                              ),
                            ),
                            TextButton(
                                onPressed: null,
                                child: Text(
                                "Terms and Conditions",
                                style: TextStyle(
                                  fontSize: 16, 
                                  fontWeight: FontWeight.bold, 
                                  color: theme.primaryColor,
                                decoration: TextDecoration.underline
                                )),
                                
                              
                            ),
                            const Text(
                              "and",
                              style: TextStyle(fontSize: 16,
                              color: Colors.black
                              ),
                            ),
                            TextButton(
                                onPressed: (){},
                                child: Text(
                                "Privacy Policy",
                                style: TextStyle(
                                  fontSize: 16, 
                                  fontWeight: FontWeight.bold,
                                  color: theme.primaryColor,
                               decoration: TextDecoration.underline
                                )
                                ),
                                
                              
                            ),
                          ],
                        ),
                       
                        const SizedBox(height: 20),
                        // Login button
                      authState.when(
                    data: (user) {
                        return LoginRigisterButton(
                          text: user != null  ? "إرسال رمز التحقق" : "تسجيل",
                          onPressed: () {
                            //  Navigator.pushReplacementNamed(context, '/home');
                            if (_formKey.currentState!.validate()) {
                              ref.read(authProvider.notifier).register(
                                _first_nameController.text,
                                _last_nameController.text,
                                    _emailController.text,
                            
                                   _selectedCode.substring(1)+_phoneController.text,
                                   _selectedGender,
                                   _selectedNationality

                                  );
                            }
                          },
                        );
                    },
                    loading: () => const Text("جاري التحميل..."),
                    error: (err, _) => LoginRigisterButton(
                          text: "تسجيل",
                          onPressed: () {
                            //  Navigator.pushReplacementNamed(context, '/home');
                            if (_formKey.currentState!.validate()) {
                              ref.read(authProvider.notifier).register(
                                _first_nameController.text,
                                _last_nameController.text,
                                    _emailController.text,
                            
                                   _selectedCode.substring(1)+_phoneController.text,
                                   _selectedGender,
                                   _selectedNationality

                                  );
                            }
                          },
                        ),
                  ),

                    
                        // Register link
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                          child: const Text(
                            "have an account? Login",
                            style: TextStyle(
                              fontSize: 16,
                              decoration: TextDecoration.underline,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                    
                        const SizedBox(height: 20),
                    
                        // Auth state
                     authState.when(
                              data: (user) {
                                if (user != null) {
                                  WidgetsBinding.instance.addPostFrameCallback((_) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>  OtpConfirmScreen(
                                          phoneNumber: _phoneController.text,
                                          type: "register",
                                        ),
                                      ),
                                    );
                                  });
                                }
                                return const SizedBox.shrink();
                              },
                              loading: () => const SizedBox.shrink(),
                              error: (err, _) {
                                // show error message
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(err.toString())),
                                  );
                                });
                                // ✅ Must still return a widget
                                return const SizedBox.shrink();
                              },
                            ),

                      ],
                    ),
                  ),
                ),
              ),
            ),

            Align(
              alignment: Alignment.topCenter,
              child: Container(
                child: Center(
                  child: Stack(
                      children: [
                        Positioned(
                          top: 2,
                          left: 0,
                          child: Image.asset('assets/images/1.png',
                          height: 80,
                          ),
                        ),

                        Positioned(
                          top: 0,
                          right: 0,
                          left: 0,
                          bottom: -40,
                          child: Image.asset('assets/images/8.png',
                          height: 300,
                          ),
                        ),
                      ],
                  )
                ),
                decoration: BoxDecoration(
                 color: theme.primaryColorDark,
                 borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                 )
                ),
                height: MediaQuery.of(context).size.height * 0.22,
                
                width: mounted ? MediaQuery.of(context).size.width * 0.9 : 0,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
