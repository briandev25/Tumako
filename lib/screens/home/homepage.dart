import 'package:flutter/material.dart';
import 'package:tumako/constants/app_colors.dart';
import 'package:tumako/screens/add_shipment.dart';
import 'package:tumako/screens/home/widgets/profile_header.dart';
import 'package:tumako/screens/home/widgets/user_actions.dart';
import 'package:tumako/screens/home/widgets/shipment_container.dart';
import '../../data/shipments_list.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  void _navigateToScreen(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileHeader(),
              SizedBox(height: 20.0),
              UserActions(),
              SizedBox(height: 20.0),
              Padding(
                padding: const EdgeInsets.only(left: 10.0),
                child: Text(
                  "Recent Shipment",
                  style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 10.0),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.38,
                child: ListView.builder(
                  itemCount: shipments.length,
                  itemBuilder: (context, index) {
                    final item = shipments[index];
                    return ShipmentContainer(
                      id: item["id"],
                      pickupDate: item["pickup_date"],
                      deliveredDate: item["delivered_date"],
                      pickupLocation: item["pickup_location"],
                      dropLocation: item["drop_location"],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.0),
        color: AppColors.backgroundColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: SizedBox(
            width: double.infinity,
            height: 52.0,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              onPressed: () {
                _navigateToScreen(context, AddShipment());
              },
              icon: Icon(Icons.local_shipping),
              label: Text(
                "Book Transit",
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
