import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sign_up_log_in_product_detail/home_Screen.dart';

import 'package:sign_up_log_in_product_detail/login_page.dart';

class productDetail extends StatefulWidget {
  @override
  _productDetail createState() => _productDetail();
}

class _productDetail extends State<productDetail> {
  int _soLuong = 1;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Container(
                width: double.infinity,
                height: screenWidth / 2.6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(30),
                  ),
                  color: Color.fromRGBO(242, 243, 242, 1),
                ),
                child: Column(
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 25, 10, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          IconButton(
                            icon: SvgPicture.asset('assets/images/back.svg'),
                            onPressed: () {
                              onPressBack();
                            },
                          ),
                          IconButton(
                            icon: SvgPicture.asset('assets/images/up.svg'),
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      children: <Widget>[
                        Center(
                          child: Image.asset(
                            'assets/images/apple.png',
                            width: screenWidth / 3.3,
                            height: screenWidth / 3.3,
                          ),
                        ),
                        Center(
                          child: SvgPicture.asset(
                            'assets/images/chuyentiep.svg',
                            width: screenWidth / 3.6,
                            height: screenWidth / 3.6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(0, 0, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 15, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "Naturel Red Apple",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                          SvgPicture.asset('assets/images/tym.svg'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 5, 0, 0),
                      child: Text(
                        "1kg, Price",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 30, 0, 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              IconButton(
                                icon: SvgPicture.asset('assets/images/dec.svg'),
                                onPressed: () {
                                  dec();
                                },
                              ),
                              const SizedBox(width: 5),
                              Container(
                                width: 50,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16.0),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                    width: 1.5,
                                  ),
                                ),
                                child: Text(
                                  "$_soLuong",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              IconButton(
                                icon: SvgPicture.asset('assets/images/inc.svg'),
                                onPressed: () {
                                  inc();
                                },
                              ),
                            ],
                          ),

                          Text(
                            "\$4.99",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 10, 0, 0),
                      child: Container(
                        width: double.infinity,
                        height: 2,
                        color: Colors.grey[350],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 10, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "Product Detail",
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SvgPicture.asset('assets/images/mota.svg'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 10, 0, 0),
                      child: Text(
                        "Apples Are Nutritious. Apples May Be Good For Weight Loss. Apples May Be Good For Your Heart. As Part Of A Healtful And Varied Diet.",
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 20, 0, 0),
                      child: Container(
                        width: double.infinity,
                        height: 2,
                        color: Colors.grey[350],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 20, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "Nutritions",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              SvgPicture.asset(
                                'assets/images/trongluong.svg',
                                width: 25,
                                height: 25,
                              ),
                              const SizedBox(width: 15),
                              SvgPicture.asset('assets/images/morong.svg'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 20, 0, 0),
                      child: Container(
                        width: double.infinity,
                        height: 2,
                        color: Colors.grey[350],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 20, 0, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "Review",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              SvgPicture.asset(
                                'assets/images/danhgia.svg',
                                width: 20,
                                height: 20,
                              ),
                              const SizedBox(width: 15),
                              SvgPicture.asset('assets/images/morong.svg'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 20, 0, 10),
                      child: SizedBox(
                        width: double.infinity,
                        height: 65,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              76,
                              185,
                              79,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: onAdd,
                          child: Text(
                            "Add To Basket",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onAdd() {
    setState(() {});
  }

  void dec() {
    setState(() {
      if (_soLuong > 1) {
        _soLuong--;
      }
    });
  }

  void inc() {
    setState(() {
      _soLuong++;
    });
  }

  void onPressBack() {
    setState(() {
      Navigator.push(context, MaterialPageRoute(builder: gotoHomeScreen));
    });
  }

  Widget gotoHomeScreen(BuildContext context) {
    return HomeScreen();
  }
}
