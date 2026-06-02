import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   double result = 0;
  // do not put anything heavy in the class it can cause performance issue
  @override
  Widget build(BuildContext context) {
    

    // Creating a object instanination of the class OutLineInputButton

    final border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.black, width: 2.0),
      //borderRadius: BorderRadius.all(Radius.circular(3))
      borderRadius: BorderRadius.circular(10), //does the same thing as above
    );

    final TextEditingController textEditingController = TextEditingController(); // okay TextEditingController() is an class and textEditingController is an object we are instancing, in this line we are creating a object from class 


    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Center(
          child: Text(
            "AppBar",
            style: TextStyle(color: Colors.white),
            textAlign: TextAlign.end,
          ),
        ),
        backgroundColor: Colors.blueGrey,
      ),
      backgroundColor: Colors.blueGrey,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              result.toString(),
              textScaler: TextScaler.linear(4),
              style: TextStyle(color: Colors.white),
            ),
            Padding(
              //padding: const EdgeInsets.all(8.0), // we don't need to use all as using all will give paddinmgs from 4 sides
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: TextField(
                controller: textEditingController,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.monetization_on),
                  prefixIconColor: Colors.blue,
                  //hintText: "Hello just write the amount",
                  hint: Text("hello there"),
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: TextInputType.number,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                style: ButtonStyle(
                  minimumSize: WidgetStatePropertyAll(Size(double.infinity, 50)),
                  backgroundColor: WidgetStatePropertyAll(Colors.black),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),//we can use it to color the text inside the TextButton widget
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)))
                
                ),
                onPressed: () {
                  setState((){
                     result = double.parse(textEditingController.text)*96;
                  });
                 
                },
                child: Text("Press Here",//we can use the style:TextStyle here just to color the button
                 ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
