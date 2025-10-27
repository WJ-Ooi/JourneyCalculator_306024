import 'package:flutter/material.dart';

class JourneyCalcScreen extends StatefulWidget {
  const JourneyCalcScreen({super.key});

  @override
  State<JourneyCalcScreen> createState() => _JourneyCalcScreenState();
}

class _JourneyCalcScreenState extends State<JourneyCalcScreen> {
  TextEditingController distController = TextEditingController();
  TextEditingController fuelEfficiencyController = TextEditingController();
  double ronPrice = 2.60;
  double dieselPrice = 2.89;
  double estiPrice = 0.00;
  bool? isChecked = false;
  bool isVisible = false;
  bool errorTextVissible = false;
  bool errorEffVissible = false;
  bool isDistZero = false;
  bool isEffZero = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 204, 38),
      
     //APP_BARBAR
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        leading: Icon(Icons.directions_car),
        title: const Text("Journey Calculator"),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              //Image
              Image.asset('assets/LogoJ.png', scale: 3),

              //Container
              Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.only(
                  right: 10,
                  left: 10,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 2.0),

                  color: const Color.fromARGB(255, 255, 228, 146),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          " Welcome to Journey Calculator Screen!",
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    SizedBox(height: 60),

                    //Input Distance
                    Row(
                      children: [
                        SizedBox(
                          width: 135,
                          child: Text(
                            'Distance: ',
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        SizedBox(
                          width: 180,
                          height: 35,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            controller: distController,
                            decoration: InputDecoration(
                              border: UnderlineInputBorder(),
                            ),
                          ),
                        ),
                        Text("  KM"),
                      ],
                    ),

                    SizedBox(height: 10),

                    //Error Validation for Distance input
                    Visibility(
                      visible: errorTextVissible,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isDistZero)
                            Text(
                              "Distance cannot be ZERO!",
                              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                          if (!isDistZero)
                            Text(
                              "Invalid input, PLEASE TRY AGAIN!",
                              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 35),

                    //Input Car Fuel Efficiency
                    Row(
                      children: [
                        Text(
                          "Car Fuel Efficiency: ",
                          style: TextStyle(fontSize: 15),
                        ),
                        SizedBox(
                          width: 180,
                          height: 35,
                          child: TextFormField(
                            keyboardType: TextInputType.number,
                            controller: fuelEfficiencyController,
                            decoration: InputDecoration(
                              border: UnderlineInputBorder(),
                            ),
                          ),
                        ),
                        Text("  KM/L"),
                      ],
                    ),

                    SizedBox(height: 10),

                    //Error Validation of Car Fuel Efficiency
                    Visibility(
                      visible: errorEffVissible,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isEffZero)
                            Text(
                              "Fuel EFficiency cannot be ZERO!",
                              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                          if (!isEffZero)
                            Text(
                              "Invalid input, PLEASE TRY AGAIN!",
                              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 15),

                    //Dropdown Button for Fuel Type
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        DropdownButton(
                          value: ronPrice,
                          items: [
                            DropdownMenuItem(value: 2.60, child: Text("RON95")),
                            DropdownMenuItem(value: 3.14, child: Text("RON97")),
                            DropdownMenuItem(
                              value: 2.89,
                              child: Text("Diesel"),
                            ),
                            DropdownMenuItem(
                              value: 5.00,
                              child: Text("RON100"),
                            ),
                          ],
                          onChanged: (double? value) {
                            setState(() {
                             if(ronPrice != 2.89){ dieselPrice = 2.89;}
                            
                              ronPrice = value!;
                            });
                          },
                        ),

                        //Dropdown Button for Diesel Type
                        if (ronPrice == 2.89)
                          DropdownButton(
                            value: dieselPrice,
                            items: [
                              DropdownMenuItem(
                                value: 2.89,
                                child: Text('Peninsular'),
                              ),
                              DropdownMenuItem(
                                value: 2.15,
                                child: Text('East Malaysia'),
                              ),
                            ],
                            onChanged: (double? value) {
                              setState(() {
                                dieselPrice = value!;
                              });
                            },
                          ),
                      ],
                    ),
                    SizedBox(height: 60),

                    //Checked Box of Subsidy
                    Row(
                      children: [
                        if (ronPrice == 2.60) Text("Subsidy: "),
                        if (ronPrice == 2.60)
                          Checkbox(
                            value: isChecked,
                            onChanged: (bool? value) {
                              setState(() {
                                isChecked = value;
                              });
                            },
                          ),
                      ],
                    ),

                    SizedBox(height: 25),

                    //ElevatedButton for Calculate and Reset
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              calculateFuelCost();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                255,
                                212,
                                82,
                              ),
                            ),
                            child: Text('Calculate'),
                          ),

                          SizedBox(width: 80),

                          ElevatedButton(
                            onPressed: () {
                              distController.clear();
                              fuelEfficiencyController.clear();
                              estiPrice = 0.00;
                              isChecked = false;
                              isVisible = false;
                              errorEffVissible = false;
                              errorTextVissible = false;

                              setState(() {});
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                255,
                                212,
                                82,
                              ),
                            ),

                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 60),

                    //Display Result
                    Visibility(
                      visible: isVisible,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.orangeAccent),
                        child: Text(
                          "Your journey estimate fuel cost = RM ${estiPrice.toStringAsFixed(2)}",
                          style: TextStyle(fontSize: 17),
                        ),
                      ),
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  //Method for Calculate Fuel Cost
  void calculateFuelCost() {
    double? dist, fuelEfficiency;
    dist = double.tryParse(distController.text);
    fuelEfficiency = double.tryParse(fuelEfficiencyController.text);
    double litre = 0;
    isVisible = false;
    errorTextVissible = false;
    errorEffVissible = false;


    if (dist == null || dist == 0) {
      setState(() {
        isVisible = false;
        errorTextVissible = true;

        if (dist == 0) {
          isDistZero = true;
        }
      });
      return;
    }

    if (fuelEfficiency == null || fuelEfficiency == 0) {
      setState(() {
        isVisible = false;
        errorEffVissible = true;

        if (fuelEfficiency == 0) {
          isEffZero = true;
        }
      });
      return;
    }

    litre = dist / fuelEfficiency;

    if (ronPrice == 2.89) {
      estiPrice = litre * dieselPrice;
    } else {
      if (isChecked == true && ronPrice == 2.60) {
        double subRonPrice = 1.99;

        if (litre > 300) {
          estiPrice = (300 * subRonPrice) + (litre - (300 * ronPrice));
        } else {
          estiPrice = (litre * subRonPrice);
        }
      } else {
        estiPrice = litre * ronPrice;
      }
    }

    if (estiPrice != 0) {
      isVisible = true;
    }

    setState(() {});
  }
}
