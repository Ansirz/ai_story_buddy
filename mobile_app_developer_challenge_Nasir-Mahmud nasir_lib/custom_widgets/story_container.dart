import 'package:flutter/material.dart';
class StoryContainer extends StatelessWidget {
  const StoryContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      width: 350,
      height: 200,
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xFF6F2BC2)
        ),
        borderRadius: BorderRadius.circular(16),
        color: Colors.transparent,

      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "STORY TEXT",
                  style: TextStyle(
                    color: Colors.white
                  ),
                ),
                Spacer(),
                Icon(Icons.book,
                  color: Colors.white
                 )
              ],
            ),
            SizedBox(height: 8,),
            SingleChildScrollView(
              child: Text("Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...",
              style: TextStyle(
                color: Colors.white
              ),
              ),
            )
          ],
        ),
      
    );
  }
}