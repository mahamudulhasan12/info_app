import 'package:flutter/material.dart';

class DataSheet extends StatefulWidget {
  const DataSheet({super.key});

  @override
  State<DataSheet> createState() => _DataSheetState();
}
List Contacts = [
  {
    "FirstName": "Mahamudul",
    "LastName": "Hasan",
    "City": "Rangpur",
    "CustomerID": "101",
  },
  {
    "FirstName": "Habib",
    "LastName": "Islam",
    "City": "Taraganj",
    "CustomerID": "102",
  },
  {
    "FirstName": "Rahim",
    "LastName": "Uddin",
    "City": "Dhaka",
    "CustomerID": "103",
  },
  {
    "FirstName": "Karim",
    "LastName": "Ahmed",
    "City": "Chattogram",
    "CustomerID": "104",
  },
  {
    "FirstName": "Sakib",
    "LastName": "Hasan",
    "City": "Khulna",
    "CustomerID": "105",
  },
  {
    "FirstName": "Tamim",
    "LastName": "Iqbal",
    "City": "Barishal",
    "CustomerID": "106",
  },
  {
    "FirstName": "Rakib",
    "LastName": "Hossain",
    "City": "Sylhet",
    "CustomerID": "107",
  },
  {
    "FirstName": "Mehedi",
    "LastName": "Hasan",
    "City": "Rajshahi",
    "CustomerID": "108",
  },
  {
    "FirstName": "Nayeem",
    "LastName": "Islam",
    "City": "Cumilla",
    "CustomerID": "109",
  },
  {
    "FirstName": "Shakil",
    "LastName": "Ahmed",
    "City": "Mymensingh",
    "CustomerID": "110",
  },
  {
    "FirstName": "Rifat",
    "LastName": "Hasan",
    "City": "Bogura",
    "CustomerID": "111",
  },
  {
    "FirstName": "Jahid",
    "LastName": "Rahman",
    "City": "Jessore",
    "CustomerID": "112",
  },
  {
    "FirstName": "Tanvir",
    "LastName": "Ahmed",
    "City": "Dinajpur",
    "CustomerID": "113",
  },
  {
    "FirstName": "Saiful",
    "LastName": "Islam",
    "City": "Kushtia",
    "CustomerID": "114",
  },
  {
    "FirstName": "Imran",
    "LastName": "Hossain",
    "City": "Pabna",
    "CustomerID": "115",
  },
  {
    "FirstName": "Nusrat",
    "LastName": "Jahan",
    "City": "Gazipur",
    "CustomerID": "116",
  },
  {
    "FirstName": "Farzana",
    "LastName": "Akter",
    "City": "Narsingdi",
    "CustomerID": "117",
  },
  {
    "FirstName": "Ayesha",
    "LastName": "Sultana",
    "City": "Tangail",
    "CustomerID": "118",
  },
  {
    "FirstName": "Sabbir",
    "LastName": "Rahman",
    "City": "Feni",
    "CustomerID": "119",
  },
  {
    "FirstName": "Jannatul",
    "LastName": "Ferdous",
    "City": "Noakhali",
    "CustomerID": "120",
  },
];

class _DataSheetState extends State<DataSheet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[200],
        title: Text("Contract",style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),),
        toolbarHeight: 50,
        elevation: 5,
        actions: [
          Icon(Icons.add),
          SizedBox(width: 10,)

        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 10,),

                Expanded(
                  flex: 2,
                  child: Text(
                    "First Name",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 30,),

                Expanded(
                  flex: 2,
                  child: Text(
                    "Last Name",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 30,),

                Expanded(
                  flex: 2,
                  child: Text(
                    "City",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Expanded(
                  child: Text(
                    "ID",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(),

            // Contact List
            Expanded(
              child: ListView.builder(
                itemCount: Contacts.length,
                itemBuilder: (context, index) {

                  Map contact = Contacts[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [

                        CircleAvatar(
                          radius: 18,
                          backgroundColor: Colors.blue,
                          child: Text(
                            contact["FirstName"][0],
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),


                        Expanded(
                          flex: 2,
                          child: Text(contact["FirstName"]),
                        ),


                        Expanded(
                          flex: 2,
                          child: Text(contact["LastName"]),
                        ),


                        Expanded(
                          flex: 2,
                          child: Text(contact["City"]),
                        ),


                        Expanded(
                          child: Text(contact["CustomerID"]),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
