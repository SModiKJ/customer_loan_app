import 'package:customer_loan_managment/emi_details/emi_details_screen.dart';
import 'package:flutter/material.dart';

import '../models/emi_details_model.dart';

class LoanDetailsScreen extends StatefulWidget {
  final String loanName;
  final int loanIndex;

  const LoanDetailsScreen({
    required this.loanName,
    required this.loanIndex,
    super.key,
  });

  @override
  State<LoanDetailsScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends State<LoanDetailsScreen> {



  @override
  Widget build(BuildContext context) {
    final List<EmiDetailsModel> emis = [
      EmiDetailsModel(paymentNumber: 1, date: '07 Dec, 2021', amount: 1200, status: 'Paid'),
      EmiDetailsModel(paymentNumber: 2, date: '07 Jan, 2021', amount: 1398, status: 'Due'),
      EmiDetailsModel(paymentNumber: 3, date: '07 Feb, 2021', amount: 3231, status: 'Pay'),
      EmiDetailsModel(paymentNumber: 4, date: '07 Mar, 2021', amount: 6542, status: 'Wait'),
      EmiDetailsModel(paymentNumber: 5, date: '07 Apr, 2021', amount: 9873, status: 'Wait'),
      EmiDetailsModel(paymentNumber: 6, date: '07 May, 2021', amount: 1232, status: 'Wait'),
      EmiDetailsModel(paymentNumber: 4, date: '07 Mar, 2021', amount: 4312, status: 'Wait'),
      EmiDetailsModel(paymentNumber: 5, date: '07 Apr, 2021', amount: 5431, status: 'Wait'),
      EmiDetailsModel(paymentNumber: 6, date: '07 May, 2021', amount: 3321, status: 'Wait'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text("Loan Details"),
        //automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        //Name
                         Text(
                              widget.loanName,
                              style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                color: Colors.black
                              ),
                            ),
                            //Total Amount
                           Text(
                              '22000',
                              style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                color: Colors.black26
                              ),
                            ),
                        //Monthly Amount
                        Text(
                          '2500/M',
                          style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: Colors.black26
                          ),
                        )

                      ],
                    ),
                    Spacer(),
                    Expanded(
                      flex: 1,
                      child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: Colors.red.shade200,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        child: Image.network(
                          'https://picsum.photos/150',
                          fit: BoxFit.cover,
                        ),
                      ),

                    ),
                  ]

                ),
              ),

            ),
          ),
          SizedBox(height: 20),
          Expanded(
              child: ListView.builder(
                  itemCount: emis.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => EmiDetailsScreen(

                              )
                          )
                        );
                      },
                      child:  Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          child: Card(
                            margin: EdgeInsets.symmetric(vertical: 8, horizontal: 5),
                            elevation: 2,
                            child: Padding(
                              padding: EdgeInsets.all( 16),
                              child: SizedBox(
                                child: Row(
                                  children: [
                                    Column(
                                      children: [
                                        CircleAvatar(
                                          backgroundColor: Colors.blue.shade50,
                                          child: Text(
                                            ' ${index + 1} ',
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10),
                                    //Date & Amount
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          emis[index].date,
                                          style: TextStyle(
                                            fontSize: 20,
                                            //fontWeight: FontWeight.bold
                                          ),
                                        ),
                                        Text(
                                          emis[index].amount.toString(),
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.grey
                                          ),
                                        ),
                                      ],
                                    ),
                                    //Button
                                    Spacer(),
                                    ElevatedButton(
                                      onPressed:() {

                                      } ,
                                      child: Text(
                                        emis[index].status,
                                        style: TextStyle(
                                            color: Colors.black
                                        ),
                                      ),
                                      style: ButtonStyle(
                                        backgroundColor: WidgetStateProperty.all<Color>(
                                          emis[index].status == 'Paid'
                                              ? Colors.green.shade300
                                              : emis[index].status == 'Due'
                                              ? Colors.red.shade300
                                              : Colors.grey.shade200,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          )
                      ),
                    );


                  }
              ),
          ),

        ],
      ),

    );
  }
}
