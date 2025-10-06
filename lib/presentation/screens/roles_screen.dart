import 'package:ewan_mobile_app/presentation/state/auth_provider.dart';
import 'package:ewan_mobile_app/presentation/widgets/appBarWidget.dart';
import 'package:ewan_mobile_app/presentation/widgets/ballsWidget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RolesScreen extends ConsumerStatefulWidget {
  const RolesScreen({super.key});

  @override
  ConsumerState<RolesScreen> createState() => _RolesScreenState();
}

class _RolesScreenState extends ConsumerState<RolesScreen> {
  bool _trainer = false;
  bool _teacher = false;
  bool _student = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = ref.read(authProvider);

   return authState.when(data: (data) {
      return Scaffold(
      appBar: AppBarWidget(),
      body: Stack(
        children: [

           BallsWidget(
                  size: 100,
                  alignment: const Alignment(1.2, 0.2),
                  opacity: 0.2,
                  color: theme.primaryColor,
                ),
                BallsWidget(
                  size: 100,
                  alignment: const Alignment(-1.2, 0.9),
                  opacity: 0.2,
                  color: theme.primaryColor,
                ),

          Container(
            padding: EdgeInsets.all(10),
            alignment: Alignment(0, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              
              children: [
                Image.asset('assets/images/1.png', height: 100, fit: BoxFit.cover,),
                Text("من انت؟",style: TextStyle(fontSize: 20,color:  Colors.blueAccent),),
            
              
            
                Container(
                  width: 300,
                  height: 500,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(child: _containerWidget(
                              context: context,
                              imageUrl:  'assets/images/teacher.png',
                              title: "معلم",
                              clicked: _teacher,
                              onPress: () {
                                setState(() {
                                  _teacher = true;
                                  _student = false;
                                  _trainer = false;
                                });
                                ref.read(authProvider.notifier).setUser(data!.copyWith(
                                  role_id: 2
                                ));
                              },
                              )),
                            Expanded(child: _containerWidget(
                              context: context,
                              imageUrl:  'assets/images/trainer.png',
                              title: "مدرب",
                              clicked: _trainer,
                              onPress: () {
                                setState(() {
                                  _teacher = false;
                                  _student = false;
                                  _trainer = true;
                                });
                                 ref.read(authProvider.notifier).setUser(data!.copyWith(
                                  role_id: 2
                                ));
                              },
                              )),
                          ],
                        ),
                      ),
                      Expanded(child: _containerWidget(
                        context: context,
                        imageUrl:  'assets/images/student.png',
                        title:"طالب",
                        clicked: _student,
                        onPress: () {
                          print("perssed");
                          setState(() {
                                  _teacher = false;
                                  _student = true;
                                  _trainer = false;
                                });
                                 ref.read(authProvider.notifier).setUser(data!.copyWith(
                                  role_id: 1
                                ));
                        },
                        )),
                    ],
                  ),
                ),
          
                ElevatedButton(
                  style: ButtonStyle(
                     shape: MaterialStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                    fixedSize: WidgetStateProperty.all( 
                      Size( MediaQuery.of(context).size.width * 0.85,  MediaQuery.of(context).size.width * 0.15)
                     ),
                    backgroundColor: MaterialStateProperty.all(
                      theme.primaryColor
                    ),
                    foregroundColor: MaterialStateProperty.all(Colors.white)
                  ),
                  onPressed: (){
                    Navigator.pushReplacementNamed(context, '/edit-profile');
                  }, child: Text("متابعة"))
              ],
            ),
          ),
        ],
      ),
    );
   },

    loading: () => const Center(child: CircularProgressIndicator()),
       error: (err, stack) => Center(child: Text("Error: $err")),   
   
   );
    
  }

Widget _containerWidget({
  bool clicked = false,
  double? hight,
  String? imageUrl,
  String? title,
  VoidCallback? onPress,
  required BuildContext context,
}) {
  final theme = Theme.of(context);
  return GestureDetector(
    onTap: onPress,
    child: AnimatedScale(
      scale: clicked ? 0.95 : 1.0, // slightly shrink on click
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: clicked ? theme.primaryColor : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              blurRadius: 2,
              color: theme.primaryColor.withOpacity(0.6),
              offset: const Offset(1, 2),
              blurStyle: BlurStyle.outer,
            )
          ],
        ),
        height: hight,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(imageUrl!, height: 100),
              Text(
                title!,
                style: TextStyle(
                  color: clicked ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

}