import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    // this.onPressed
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // final Function()? onPressed;
  final TapGestureRecognizer _termsRecognizer = TapGestureRecognizer();

  void onPressed() {
    print('Button clicked!');
  }

  @override
  void dispose() {
    _termsRecognizer.dispose(); // important
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 100),
              Text(
                "Welcome",
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),

              SizedBox(height: 10),
              Text(
                "Start by entering your phone number to continue",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  fontSize: 15,
                  color: Colors.grey.shade700,
                ),
              ),

              SizedBox(height: 30),
              Text(
                "Phone Number",
                style: TextStyle(fontSize: 15, color: Colors.grey.shade700),
              ),
              SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  hintText: "+234 800 000 0000",
                  fillColor: Colors.grey[200],
                  filled: true,
                ),
              ),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(550, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: Colors.grey[500],
                  foregroundColor: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Continue"),

                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Center(
                child: RichText(
                
                  text: TextSpan(
                    
                    text: 'By continuing you agree to our ',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    children: [
                      TextSpan(
                        text: 'Terms and privacy',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                        // making it clickable
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            print('Terms met!');
                            // here will navigate me to terms page
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
