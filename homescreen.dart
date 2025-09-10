import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  bool isInitdesign = true; // حالة لتحديد هل العد خلص ولا لسه

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TweenAnimationBuilder",style: TextStyle(color: Colors.yellowAccent),),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () => setState(() {
                isInitdesign=!isInitdesign;
              }),
              child: AnimatedContainer(
                duration: Duration(
                  microseconds: 500,
                ),
                width:isInitdesign? 300:100,
                height: 100,
                decoration: BoxDecoration(
                  color:isInitdesign? Colors.amber:Colors.black,
                  borderRadius: BorderRadius.circular(10)
                ),child: Center(
                  child: isInitdesign ?
                  SizedBox(
                    width: 250.0,
                    child: DefaultTextStyle(
                      style: const TextStyle(
                        fontSize: 30.0,
                        fontFamily: 'Agne',
                      ),
                      child: Center(
                        child: AnimatedTextKit(
                          animatedTexts: [
                            TypewriterAnimatedText('click here'),
                            TypewriterAnimatedText('subscrib'),
                        
                          ],
                          
                        ),
                      ),
                    ),
                  ):
                  CircularProgressIndicator(
                    color: Colors.white,
                  )
              
                  
                ),
              ),
            ),
          ],
        ),
      )
    );
  }

  // 
}



//TextStyle _getTextStyle() {
  //   return const TextStyle(
  //     fontSize: 80,
  //     fontWeight: FontWeight.bold,
  //     color: Colors.blueAccent,
  //   );
  // }