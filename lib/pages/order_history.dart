import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/orders.dart';

class OrderHistory extends StatefulWidget {
  const OrderHistory({super.key});
  @override
  State<OrderHistory> createState() => _OrderHistoryState();
}

class _OrderHistoryState extends State<OrderHistory> {
  late var history = Orders().history();
  final money = NumberFormat.simpleCurrency(locale: 'en_US');
  String price(int cents) => money.format(cents / 100);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Order history')),
    body: StreamBuilder(
      stream: history,
      builder: (context, snapshot) {
        if (snapshot.hasError)
          return Center(
            child: TextButton.icon(
              onPressed: () => setState(() => history = Orders().history()),
              icon: const Icon(Icons.refresh),
              label: const Text('Could not load orders. Retry'),
            ),
          );
        if (!snapshot.hasData)
          return const Center(child: CircularProgressIndicator());
        final docs = snapshot.data!.docs;
        final cached = snapshot.data!.metadata.isFromCache;
        if (docs.isEmpty)
          return Center(
            child: Text(
              cached
                  ? 'Connect to load your orders.'
                  : 'No orders yet. Explore the menu!',
            ),
          );
        return ListView.builder(
          padding: const EdgeInsets.all(14),
          itemCount: docs.length + 1,
          itemBuilder: (context, i) {
            if (i == 0)
              return Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  cached
                      ? 'Saved on this device • Demo orders'
                      : 'Demo orders • Newest first',
                ),
              );
            final doc = docs[i - 1];
            final d = doc.data();
            final date = DateFormat(
              'MMM d, yyyy • HH:mm',
            ).format(d['createdAt'].toDate());
            return Card(
              key: ValueKey(doc.id),
              child: ExpansionTile(
                title: Text(date),
                subtitle: Text(
                  '${d["quantity"]} items • ${price(d["totalCents"])}',
                ),
                children: [
                  for (final item in d['items'])
                    ListTile(
                      title: Text('${item["quantity"]} × ${item["name"]}'),
                      subtitle: item['addons'].isEmpty
                          ? null
                          : Text(item['addons'].join(', ')),
                      trailing: Text(price(item['cents'])),
                    ),
                ],
              ),
            );
          },
        );
      },
    ),
  );
}
