import 'package:flutter/material.dart';

class Mbsheet extends StatefulWidget {
  const Mbsheet({super.key});

  @override
  State<Mbsheet> createState() => _MbsheetState();
}

class _MbsheetState extends State<Mbsheet> {
  void _showModelSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 350,
          child: Column(
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Share Options',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.facebook_outlined,
                          color: Colors.lightBlue,
                        ),
                        title: const Text("Facebook"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.message_outlined,
                          color: Colors.green,
                        ),
                        title: const Text("Message"),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.transfer_within_a_station_outlined,
                          color: Colors.orange,
                        ),
                        title: const Text("Transfer"),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modal Bottom Sheet'),
        titleTextStyle: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
        backgroundColor: const Color.fromARGB(255, 233, 214, 214),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 245, 5, 5),
          ),
          onPressed: () => _showModelSheet(context),
          child: const Text('Click me'),
        ),
      ),
    );
  }
}
