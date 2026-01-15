import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'widgets/navBar.dart';
import 'dart:math' as math;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: SingleChildScrollView(
        child: Column(
        children: [
          Stack(
            children: [
              _header(),
              _poin(),
              _saldo(),
              _kupon(),
              _promo(),
            ],
          )
        ],
      ),
      ),
      bottomNavigationBar: bottomNavBar(),
    );
  }

  Widget _header(){
    return Container(
      height: 150,
      width: MediaQuery.of(context).size.width,
      color: Colors.blueAccent,
      child: 
        Stack(
          children: [
            Positioned(
              top : -60,
              left: -50,
              child : Transform.rotate(
                angle: math.pi/6,
                child: Container(
                  height: 150,
                  width: 100,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(50
                    )),
                    
                  ),
                )
              ),
            ),
          Positioned(
            top: 20,
            left: 20,
            child:  Text("My Flutter", style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold,),)
          )
         
          ],
        )
    );
  }

  Widget _poin(){
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 100),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        boxShadow: [BoxShadow(
          color: Colors.grey.withOpacity(1),
          blurRadius: 5,
          spreadRadius: 5,
          offset: Offset(2,2)
        ),
        ]
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset('assets/icons/heart-circle-bolt-solid-full.svg', width: 40, color: Colors.blueAccent,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Poin Anda", style: TextStyle(fontWeight: FontWeight.bold)),
                  Row(
                    children: [
                      Text("100", style: TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold),),
                      Text("Poin", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),),
                    ],
                  )
                ],
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Total Pembelian", style: TextStyle(fontWeight: FontWeight.bold),),
              Row(
                children: [
                  SvgPicture.asset('assets/icons/truck-fast-solid-full.svg', width: 20, color: Colors.red,),
                  SizedBox(width: 10,),
                  Text("20.0", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 20),),
                  SizedBox(width: 5,),                 
                  Text("ltr"),
                  SizedBox(width: 5,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.all(Radius.circular(10))
                    ),
                    child: 
                    Text("Jan 2026"),
                  )
                ],
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _saldo(){
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, top: 220),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(10)),
        boxShadow: [
          BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 5,
          blurRadius: 5,
          offset: Offset(2, 2),
          )
        ]
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.abc_outlined, color: Colors.red, size: 30,),
                  Text("Saldo", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),),
                ],
              ),
              Text("Rp. 5.000.000", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
            ],
          ),
          Divider(color: Colors.grey.withOpacity(0.5),),
          SizedBox(height: 30,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                   Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.red.shade600,
                      borderRadius: BorderRadius.all(Radius.circular(15))
                    ),
                    child: Icon(Icons.qr_code, size: 40, color: Colors.white,),
                  ),
                  Text("Bayar", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),)
                ],
              ),
              Column(
                children: [
                   Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.green.shade600,
                      borderRadius: BorderRadius.all(Radius.circular(15))
                    ),
                    child: Icon(Icons.airplane_ticket_outlined, size: 40, color: Colors.white,),
                  ),
                  Text("My Voucher", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),)
                ],
              ),
              Column(
                children: [
                   Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.blue.shade600,
                      borderRadius: BorderRadius.all(Radius.circular(15))
                    ),
                    child: Icon(Icons.info, size: 40, color: Colors.white,),
                  ),
                  Text("Info", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),)
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _kupon(){
    return Container(
      margin: const EdgeInsets.only(top: 450, left: 20, right: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(15)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 5,
            blurRadius: 5,
            offset: Offset(2, 2)
          )
        ],
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.blueAccent,
          const Color.fromARGB(255, 25, 81, 176)
        ] )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            children: [
              Icon(Icons.fire_truck_rounded, size: 50, color: Colors.white,),
              SizedBox(width: 10,),
              Text("Kupon BBM 2020", style: TextStyle(color: Colors.white, fontSize: 15),),
            ],
          ),
          Container(
            height: 50,
            padding: EdgeInsets.all(1),
            decoration: BoxDecoration(
              color: Colors.white
            ),
          ),
          Text("100", style: TextStyle(color: Colors.white, fontSize: 25),)
        ],
      ),
    );
  }

  Widget _promo(){
    return Container(
      margin: const EdgeInsets.only(top:570),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Event & Promo", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
              Text("Lihat Semua",  style: TextStyle(fontSize: 15, color: Colors.red))
            ],
          ),
          SizedBox(height: 15,),
          Text("Tingkatkan transaksi di MyPertamina dan dapatkan keuntungannya!!! Segera Praktekan Code ini Ya", textAlign: TextAlign.justify,),
          SizedBox(height: 15,),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: Image.asset("assets/images/banner2.jpg"),
          )
        ],
      ),
    );
  }
 
}
