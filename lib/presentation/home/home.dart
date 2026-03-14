import 'package:age_calculator/presentation/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Get.put(HomeController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<HomeController>(
        builder: (controller) {
          return Column(
            children: [
              Text(
                "Select Your date of birth",
                style: TextStyle(fontSize: 14, color: Colors.black),
              ),
              TextButton(
                onPressed: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime(1990, 7, 25),
                    firstDate: DateTime(1950),
                    lastDate: DateTime(2028),
                  );

                  controller.fromDate = pickedDate ?? DateTime.now();
                },
                child: Text("Select FromDate"),
              ),
              TextButton(
                onPressed: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime(1990, 7, 25),
                    firstDate: DateTime(1950),
                    lastDate: DateTime(2028),
                  );

                  controller.toDate = pickedDate ?? DateTime.now();
                },
                child: Text("Select To date"),
              ),
              ElevatedButton(
                onPressed: () {
                  controller.calculateAgeExact(
                    controller.fromDate,
                    controller.toDate,
                  );
                },
                child: Row(
                  children: [Icon(Icons.calendar_month), Text("Calculator")],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 200,
                width: double.infinity,
                child: Text(controller.age),
              ),
            ],
          );
        },
      ),
    );
  }
}
