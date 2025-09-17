import 'package:customer_loan_managment/authentication/login.dart';
import 'package:customer_loan_managment/dashboard/home_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int selectedIndexPath = 0;

  static List<Widget> navigationOption = <Widget>[
    HomeScreen(),
    Login()
  ];

  void onItemTapped(int index) {
    setState(() {
      selectedIndexPath = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              //Options
              InkWell(
                onTap: () {

                },
                child: CircleAvatar(
                  child: Icon(Icons.vertical_distribute_sharp),
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                ),
                //
              ),
              SizedBox(width: 10),
              //Name
              Text(
                "Hello, Sourabh",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(width: 10),
              Spacer(),
              //Name
              InkWell(
                onTap: () {

                },
                child: CircleAvatar(
                  child: Icon(Icons.person),
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),


      ),
      body: Center(
        child: navigationOption.elementAt(selectedIndexPath),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
        ],
        currentIndex: selectedIndexPath,
        selectedItemColor: Colors.amber[800],
        onTap: onItemTapped,
      ),
    );
  }
}
