import 'package:flutter/material.dart';

// ✅ إصلاح: تحويل到 StatefulWidget عشان العنوان يتغير عند الحفظ
class MyCurrentLocation extends StatefulWidget {
  const MyCurrentLocation({super.key});

  @override
  State<MyCurrentLocation> createState() => _MyCurrentLocationState();
}

class _MyCurrentLocationState extends State<MyCurrentLocation> {
  // ✅ إصلاح: العنوان يبدأ افتراضي ويتغير عند الحفظ
  String currentAddress = '6901 Hollywood Blv';

  void openLocationSearchBox(BuildContext context) {
    // ✅ إصلاح: حقل نصي لكتابة العنوان الجديد
    final TextEditingController addressTextController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Your Location'),
        content: TextField(
          controller: addressTextController,
          decoration: InputDecoration(
            hintText: 'Search address..',
          ),
        ),
        actions: [
          MaterialButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          // ✅ إصلاح: عند الضغط على Save يتغير العنوان
          MaterialButton(
            onPressed: () {
              setState(() {
                currentAddress = addressTextController.text.isNotEmpty
                    ? addressTextController.text
                    : currentAddress;
              });
              Navigator.pop(context);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Text(
            'Deliver now',
            style: TextStyle(color: Theme.of(context).colorScheme.primary),
          ),
          GestureDetector(
            onTap: () => openLocationSearchBox(context),
            child: Row(
              children: [
                // ✅ إصلاح: العنوان يتغير بعد الحفظ
                Text(
                  currentAddress,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.inversePrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.keyboard_arrow_down_rounded),
              ],
            ),
          ),
        ]
      ),
    );
  }
}
