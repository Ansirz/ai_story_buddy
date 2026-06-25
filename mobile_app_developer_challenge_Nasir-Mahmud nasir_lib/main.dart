import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:notifier_test/pages/home_page.dart';
void main(){
  WidgetsFlutterBinding.ensureInitialized();
     Lottie.cache.maximumSize = 6; 
  runApp(
    
    ProviderScope(
      child: MaterialApp(
        
        theme: ThemeData(
          fontFamily: "Poppins"
        ),
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    )
  );
}
