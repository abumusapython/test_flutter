import 'package:flutter/material.dart';

class Login_page extends StatefulWidget {
  const Login_page({super.key});

  @override
  State<Login_page> createState() => _Login_pageState();
}

class _Login_pageState extends State<Login_page> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final formkey = GlobalKey<FormState>();
  var bottomnavigationbarstate = 0;
  var obsecure = true;
  Icon passIcon = Icon(
    Icons.visibility_off,
    size: 30,
    color: Colors.blue,
  );
  bool switchvalue = false;
  bool checkboxvalue = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: scaffoldKey,
        appBar: AppBar(
          toolbarHeight: 100,
          title: Text(
            'MD. ABU MUSA',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
          elevation: 0.4,
          leading: IconButton(
            onPressed: () {
              scaffoldKey.currentState!.openDrawer();
            },
            icon: Icon(Icons.person),
            color: Colors.white,
            iconSize: 30,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Icon(
                Icons.notifications_active,
                color: Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
        drawer: Drawer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DrawerHeader(
                child: Text(
                  'MD. ABU MUSA',
                  style: TextStyle(
                    fontSize: 30,
                  ),
                ),
              ),
              Text(
                "Home",
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
              Text(
                "Contact",
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
              Text(
                "About",
                style: TextStyle(
                  fontSize: 30,
                ),
              ),
            ],
          ),
        ),
        body: Container(
          child: Form(
            key: formkey,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Container(
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 300,
                        child: Center(
                          child: Text(
                            'Wellcome',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
                      Divider(
                        endIndent: 110,
                        indent: 110,
                        thickness: 5,
                        color: Colors.blue,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'This field requers';
                          } else {
                            return null;
                          }
                        },
                        onChanged: (value) {
                          print(value);
                        },
                        // minLines: 1,
                        // maxLines: 3,
                        // keyboardType: TextInputType.phone,
                        style: TextStyle(
                          fontSize: 20,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.email,
                            size: 30,
                            color: Colors.blue,
                          ),
                          suffixIcon: Icon(
                            Icons.person,
                            size: 30,
                            color: Colors.blue,
                          ),
                          contentPadding: EdgeInsets.all(20),
                          label: Text('Enter E-Mail'),
                          labelStyle: TextStyle(
                            fontSize: 20,
                          ),
                          hintText: 'Enter your e-mail address',
                          hintStyle: TextStyle(
                            fontSize: 20,
                          ),
                          // border: OutlineInputBorder(
                          //   borderRadius: BorderRadius.circular(50),
                          //   borderSide: BorderSide(
                          //     color: Colors.red,
                          //     width: 10,
                          //   ),
                          // ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                              strokeAlign: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'This field is requerd';
                          } else {
                            return null;
                          }
                        },
                        obscureText: obsecure,
                        obscuringCharacter: '*',
                        style: TextStyle(
                          fontSize: 20,
                        ),
                        decoration: InputDecoration(
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(40),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.password_sharp,
                            size: 30,
                            color: Colors.blue,
                          ),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              setState(
                                () {
                                  if (obsecure) {
                                    obsecure = false;
                                    passIcon = Icon(
                                      Icons.visibility,
                                      size: 30,
                                      color: Colors.blue,
                                    );
                                  } else if (!obsecure) {
                                    obsecure = true;
                                    passIcon = Icon(
                                      Icons.visibility_off,
                                      size: 30,
                                      color: Colors.blue,
                                    );
                                  }
                                },
                              );
                            },
                            child: passIcon,
                          ),
                          contentPadding: EdgeInsets.all(20),
                          label: Text('Enter Password'),
                          labelStyle: TextStyle(
                            fontSize: 20,
                          ),
                          hintText: 'Enter your password',
                          hintStyle: TextStyle(
                            fontSize: 20,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                            borderSide: BorderSide(
                              color: Colors.blue,
                              width: 5,
                              strokeAlign: 10,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Switch(
                            value: switchvalue,
                            onChanged: (value) {
                              setState(() {
                                switchvalue = !switchvalue;
                              });
                            },
                          ),
                          Tooltip(
                            message: 'Agre',
                            child: Checkbox(
                              value: checkboxvalue,
                              onChanged: (value) {
                                setState(() {
                                  checkboxvalue = !checkboxvalue;
                                });
                              },
                            ),
                          )
                        ],
                      ),
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          color: Colors.blue,
                        ),
                        child: OutlinedButton(
                          onPressed: () {
                            if (formkey.currentState!.validate()) {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text('Log in Successfully'),
                                    content: Text('Welcome'),
                                  );
                                },
                              );
                            }
                            ;
                          },
                          child: Text(
                            'Log in',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // height: 300,
                  // width: 300,
                  // decoration: BoxDecoration(
                  //   color: Colors.green,
                  //   gradient: LinearGradient(
                  //     colors: [
                  //       Colors.blue,
                  //       Colors.red,
                  //     ],
                  //     begin: Alignment.topCenter,
                  //     end: Alignment.bottomCenter,
                  //   ),
                  //   border: Border.all(
                  //     color: Colors.white,
                  //     width: 5,
                  //   ),
                  //   borderRadius: BorderRadius.only(
                  //     bottomLeft: Radius.circular(60),
                  //     topRight: Radius.circular(60),
                  //   ),
                  //   // shape: BoxShape.circle,
                  //   boxShadow: [
                  //     BoxShadow(
                  //       blurRadius: 30,
                  //       color: Colors.red,
                  //     ),
                  //   ],
                  // ),
                ),
              ),
            ),
          ),
        ),
        // floatingActionButton: FloatingActionButton.large(
        //   onPressed: () {},
        //   backgroundColor: Colors.blue,
        //   child: Icon(
        //     Icons.add,
        //     color: Colors.white,
        //   ),
        // ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home,
                size: 40,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.message,
                size: 40,
              ),
              label: 'Message',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.settings,
                size: 40,
              ),
              label: 'Settings',
            ),
          ],
          backgroundColor: Colors.blue,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white.withOpacity(0.6),
          currentIndex: bottomnavigationbarstate,
          onTap: (index) {
            setState(
              () {
                bottomnavigationbarstate = index;
              },
            );
          },
          selectedFontSize: 20,
          unselectedFontSize: 15,
        ),
      ),
    );
  }
}
