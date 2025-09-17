import 'package:customer_loan_managment/loan_details/loan_details_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> loans = [
    'Home Loan',
    'Car Loan',
    'Personal Loan',
    'Education Loan',
    'Gold Loan',
    'Home Loan',
    'Car Loan',
    'Personal Loan',
    'Education Loan',
    'Gold Loan',
  ];
  final List<Color> cardColors = [
    Colors.green.shade100,
    Colors.blue.shade100,
    Colors.orange.shade100,
    Colors.purple.shade100,
    Colors.red.shade100,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SingleChildScrollView(
        child:  Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Loan Text
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Get Loans in Minutes!",
                  style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w500
                  ),
                ),
              ),
              //Current loan
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Currently you have 2 loans",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey
                  ),
                ),
              ),
              //About loan
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child:  Row(
                  children: [
                    Expanded(
                      child:Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.green.shade100,
                        child: Container(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                child: Icon(Icons.currency_rupee),
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),

                              Text(
                                "All Loan Amounts",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                              Text(
                                "Rs. 200000",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Expanded(
                      child:Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        color: Colors.blue.shade100,
                        child: Container(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                child: Icon(Icons.currency_rupee),
                                backgroundColor: Colors.orange,
                                foregroundColor: Colors.white,
                              ),
                              Text(
                                "Monthly payments",
                                style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold
                                ),
                              ),
                              Text(
                                "Rs. 10,000",
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FontStyle.italic
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Loans",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                  ),
                ),
              ),

              //All Loans
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  // padding: EdgeInsets.all(10),
                 // margin: EdgeInsets.all(16),
                  height: 500,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: loans.length,
                    itemBuilder: ( BuildContext context, int index){
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                                builder: (context) => LoanDetailsScreen(
                                  loanName: loans[index],
                                  loanIndex: index + 1,
                                ),
                            )
                          );
                        },
                        child: Card(
                          color: cardColors[index % cardColors.length],
                          elevation: 5,
                          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                          child: SizedBox(
                            height: 120,
                            // width: 300,// Set your desired fixed height here
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      //Loan Count
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 16),
                                        child: Text(
                                          'Loan ${index + 1}',
                                          style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold
                                          ),
                                        ),
                                      ),
                                      //Loan Name
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 16),
                                        child: Text(
                                          loans[index],
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey
                                          ),
                                        ),
                                      ),
                                      //Loan Amount
                                      Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 16),
                                        child: Text(
                                          '12000',
                                          style: TextStyle(
                                              fontSize: 25,
                                              fontWeight: FontWeight.bold
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                //Image
                                Expanded(
                                  flex: 1,
                                  child: Image.network(
                                    'https://picsum.photos/150', // Use a reliable placeholder URL for testing
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );


                    },
                  ),
                ),

              ),

            ],
          ),



      ),
    );
  }
}
