import '../services/orders.dart';
import 'package:delivery_app/components/my_button.dart';
import 'package:delivery_app/models/resturant.dart'; // ✅ إصلاح: استيراد Resturant
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:provider/provider.dart'; // ✅ إصلاح: استيراد Provider

import 'delivery_progress_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = false;

  String? _validateExpiry(String? value) {
    final date = RegExp(r'^([0-9]{2})/([0-9]{2})$').firstMatch(value ?? '');
    if (date == null) return 'Use MM/YY';
    final month = int.parse(date[1]!);
    final year = 2000 + int.parse(date[2]!);
    if (month < 1 || month > 12) return 'Month must be 01-12';
    final now = DateTime.now();
    if (year < now.year || (year == now.year && month < now.month)) {
      return 'Expired: ${date[1]}/$year';
    }
    return null;
  }

  final orders = Orders();
  bool saving = false;

  Future<void> userTappedPay() async {
    final cart = context.read<Resturant>();
    if (saving || cart.cart.isEmpty || !formKey.currentState!.validate())
      return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm demo order'),
        content: Text(
          '${cart.getTotalItems()} items • USD ${cart.getTotalPrice().toStringAsFixed(2)}\nNo payment will be taken.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save order'),
          ),
        ],
      ),
    );
    if (!mounted || confirm != true || saving) return;
    setState(() => saving = true);
    try {
      await orders.save(cart);
    } catch (_) {
      if (!mounted) return;
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not confirm your order. Check your connection and retry.',
          ),
        ),
      );
      return;
    }
    if (!mounted) return;
    cart.clearCart();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DeliveryProgressPage()),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !saving,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("Checkout"),
        ),
        // ✅ إصلاح: SingleChildScrollView عشان ما يصير overflow لما تظهر لوحة المفاتيح
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Demo checkout • Use test card details only.'),
              CreditCardWidget(
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardHolderName,
                cvvCode: cvvCode,
                showBackView: isCvvFocused,
                onCreditCardWidgetChange: (p0) {},
              ),

              // credit card form
              CreditCardForm(
                autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                expiryDateValidator: _validateExpiry,
                inputConfiguration: const InputConfiguration(
                  expiryDateDecoration: InputDecoration(
                    labelText: 'Expiry (MM/YY)',
                    hintText: '12/30',
                    helperText: '12/30 = Dec 2030',
                    errorMaxLines: 2,
                  ),
                ),
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardHolderName,
                cvvCode: cvvCode,
                onCreditCardModelChange: (data) {
                  setState(() {
                    cardNumber = data.cardNumber;
                    expiryDate = data.expiryDate;
                    cardHolderName = data.cardHolderName;
                    cvvCode = data.cvvCode;
                  });
                },
                formKey: formKey,
              ),

              MyButton(
                onTap: saving ? null : userTappedPay,
                text: saving ? 'Saving…' : 'Review order',
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
