import 'package:flutter/material.dart';

class Homepageview extends StatefulWidget {
  const Homepageview({super.key});

  @override
  State<Homepageview> createState() => _HomepageviewState();
}

class _HomepageviewState extends State<Homepageview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(child: Text("Flutter Training")),
              Text("Training Flutter"),
              Text("Training Flutter"),
              Text("Training Flutter"),

              Padding(
                padding: const EdgeInsets.only(top: 50, left: 50),
                child: Container(
                  width: 150,
                  height: 100,
                  color: Colors.amber,
                  child: Center(child: Text("Contner text")),
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text("pavan"), Text("Kalyan")],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
