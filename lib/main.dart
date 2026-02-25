import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTip',
      theme: ThemeData(
        primaryColor: Colors.blue,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          displaySmall: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const UTip(),
    );
  }
}

class UTip extends StatefulWidget {
  const UTip({super.key});

  @override
  State<UTip> createState() => _UTipState();
}

class _UTipState extends State<UTip> {
  int _person = 1;
  double _billTotal = 0.0;
  double tipPercentage = 0.0;

  // Total tip for entire bill
  double totalTip() {
    return _billTotal * tipPercentage;
  }

  // Total bill amount (bill + tip)
  double totalBill() { 
    return _billTotal + totalTip();
  }

  // Tip per person
  double tipPerPerson() {
    return totalTip() / _person;
  }

  void _incrementPerson() {
    setState(() {
      _person++;
    });
  }

  void _decrementPerson() {
    setState(() {
      if (_person > 1) {
        _person--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double totalBillAmount = totalBill();
    final double totalTipAmount = totalTip();
    final double tipEachPerson = tipPerPerson();

    return Scaffold(
      appBar: AppBar(title: const Text('UTip App')),
      body: Column(
        children: [
          // TOP CARD → TOTAL BILL AMOUNT
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 199, 179, 233),
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Total Bill Amount',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    '\$${totalBillAmount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.displaySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: 500,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: BillAmount(
                      onChanged: (value) {
                        setState(() {
                          _billTotal = double.tryParse(value) ?? 0.0;
                        });
                      },
                    ),
                  ),

                  CounterWidget(
                    person: _person,
                    onIncrement: _incrementPerson,
                    onDecrement: _decrementPerson,
                  ),

                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Tip',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          '${(tipPercentage * 100).round()}%',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),

                  // TOTAL TIP
                  Text(
                    'Total Tip: \$${totalTipAmount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  // TIP PER PERSON
                  Text(
                    'Tip Per Person: \$${tipEachPerson.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  TipSlider(
                    tipPercentage: tipPercentage,
                    onChanged: (value) {
                      setState(() {
                        tipPercentage = value;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BillAmount extends StatelessWidget {
  const BillAmount({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: onChanged,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Bill Amount',
        prefixIcon: Icon(Icons.attach_money),
      ),
    );
  }
}

class TipSlider extends StatelessWidget {
  const TipSlider({
    super.key,
    required this.tipPercentage,
    required this.onChanged,
  });

  final double tipPercentage;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(
      min: 0,
      max: 0.5,
      divisions: 5,
      value: tipPercentage,
      onChanged: onChanged,
    );
  }
}

class CounterWidget extends StatelessWidget {
  const CounterWidget({
    super.key,
    required this.person,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int person;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('Split', style: Theme.of(context).textTheme.titleLarge),
        ),
        Row(
          children: [
            IconButton(onPressed: onDecrement, icon: const Icon(Icons.remove)),
            Text(
              '$person',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            IconButton(onPressed: onIncrement, icon: const Icon(Icons.add)),
          ],
        ),
      ],
    );
  }
}

