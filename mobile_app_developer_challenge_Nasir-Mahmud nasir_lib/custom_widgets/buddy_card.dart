import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
class BuddyCard extends StatelessWidget {
  
  const BuddyCard({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Column(
          children: [
      Container(
       width: 200,
       height: 240,
       decoration: BoxDecoration(
      
         borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color(0xFF6F2BC2)
        )
       ),
        child:  Column(
                 
           children: [
                RepaintBoundary(child: Lottie.asset("assets/animations/Pip.json")),
              Spacer(),
               Container(
                 padding: EdgeInsets.all(8),
                 width: double.infinity,
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.only(
                 bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16))
                 ),
                 child: Center(
                   child: Text(
                              "Pip"
                   ),
                 ),
               )
           ],
          ),
        
      )
          ],
        ); 
  }
}