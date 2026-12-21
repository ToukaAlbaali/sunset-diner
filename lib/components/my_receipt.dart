import 'package:delivery_app/models/resturant.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyReceipt extends StatelessWidget {
  const MyReceipt({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(left: 25, right:25 , bottom: 25, top:50) ,
      // ✅ إصلاح: عشان الـ SingleChildScrollView يعرف المساحة المتاحة
      child: SizedBox(
        width: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text("Thank you for your order!"),
              SizedBox(height: 25),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).colorScheme.secondary),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(25),
                // ✅ إصلاح: قراءة الإيصال المحفوظ بدل السلة الفاضية
                child: Consumer<Resturant>(
                  builder: (context, Resturant, child) =>
                      Text(Resturant.lastReceipt),
                ),
              ),
              SizedBox(height: 25),
              Text("Estimated delivery time is: 4:10 PM"),
            ],
          ),
        ),
      ),
    );
  }
}
