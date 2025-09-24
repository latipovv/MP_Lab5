import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('All Tasks Demo')),
        body: Center(
          // 👇 Pick the widget you want to run by uncommenting:
          // child: Task1_1(), // Container color & height
          // child: Task1_2(), // Container with Icon
          // child: Task1_3(), // BoxDecoration rounded
          // child: Task1_4(), // Container with margin

          // child: Task2_1(), // Column add two children
          // child: Task2_2(), // Row instead of Column
          // child: Task2_3(), // Row spaceEvenly
          // child: Task2_4(), // Column start align

          // child: Task3_1(), // TextField labelText
          // child: Task3_2(), // TextField obscureText
          // child: Task3_3(), // TextField with icon
          // child: Task3_4(), // TextField with controller

          // child: Task4_1(), // Expanded both
          // child: Task4_2(), // flex property
          // child: Task4_3(), // Column with Expanded
          // child: Task4_4(), // Spacer in Row

          // child: Challenge1(), // User Profile Card
          child: Challenge2(), // Product List Item
        ),
      ),
    );
  }
}

//
// ========== TASK 1: Container ==========
//

// Task 1.1 (Easy): Change color to redAccent and height to 150
class Task1_1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.redAccent,
      height: 150,
      width: 100,
      child: const Text('Hello!'),
    );
  }
}

// Task 1.2 (Easy): Replace Text with Icon
class Task1_2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.redAccent,
      height: 150,
      width: 100,
      child: const Icon(Icons.home),
    );
  }
}

// Task 1.3 (Medium): Use BoxDecoration with rounded corners
class Task1_3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      height: 150,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: const Icon(Icons.home),
    );
  }
}

// Task 1.4 (Medium): Add margin
class Task1_4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20.0),
      padding: const EdgeInsets.all(16.0),
      height: 150,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: const Icon(Icons.home),
    );
  }
}

//
// ========== TASK 2: Column / Row ==========
//

// Task 2.1 (Easy): Add two more children to Column
class Task2_1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const <Widget>[
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50), // added
        Icon(Icons.star, size: 50), // added
      ],
    );
  }
}

// Task 2.2 (Easy): Change Column to Row
class Task2_2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: const <Widget>[
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

// Task 2.3 (Medium): Row with spaceEvenly
class Task2_3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const <Widget>[
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

// Task 2.4 (Medium): Column with crossAxisAlignment.start
class Task2_4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const <Widget>[
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

//
// ========== TASK 3: TextField ==========
//

// Task 3.1 (Easy): Change labelText
class Task3_1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Enter your password',
        ),
      ),
    );
  }
}

// Task 3.2 (Easy): obscureText true
class Task3_2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: TextField(
        obscureText: true,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: 'Enter your password',
        ),
      ),
    );
  }
}

// Task 3.3 (Medium): Add Icon in decoration
class Task3_3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: TextField(
        obscureText: true,
        decoration: InputDecoration(
          icon: Icon(Icons.lock),
          border: OutlineInputBorder(),
          labelText: 'Enter your password',
        ),
      ),
    );
  }
}

// Task 3.4 (Medium): Use TextEditingController
class Task3_4 extends StatefulWidget {
  @override
  State<Task3_4> createState() => _Task3_4State();
}

class _Task3_4State extends State<Task3_4> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            obscureText: true,
            decoration: const InputDecoration(
              icon: Icon(Icons.lock),
              border: OutlineInputBorder(),
              labelText: 'Enter your password',
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final value = _controller.text;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('You entered: $value')),
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}

//
// ========== TASK 4: Expanded / Flex / Spacer ==========
//

// Task 4.1 (Easy): Wrap BOTH containers with Expanded
class Task4_1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(child: Container(height: 100, color: Colors.red)),
        Expanded(child: Container(height: 100, color: Colors.green)),
      ],
    );
  }
}

// Task 4.2 (Medium): Use flex property
class Task4_2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          flex: 1,
          child: Container(height: 100, color: Colors.red),
        ),
        Expanded(
          flex: 2,
          child: Container(height: 100, color: Colors.green),
        ),
      ],
    );
  }
}

// Task 4.3 (Medium): Replace Row with Column
class Task4_3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          flex: 1,
          child: Container(color: Colors.red),
        ),
        Expanded(
          flex: 2,
          child: Container(color: Colors.green),
        ),
      ],
    );
  }
}

// Task 4.4 (Medium): Spacer to push containers apart
class Task4_4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(width: 100, height: 100, color: Colors.red),
        const Spacer(),
        Container(width: 100, height: 100, color: Colors.green),
      ],
    );
  }
}

//
// ========== TASK 5: Widget Tree Challenges ==========
//

// Challenge 1: User Profile Card
class Challenge1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        children: [
          // Row with avatar + username
          Row(
            children: [
              const CircleAvatar(child: Text('A')),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('User Name',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('@username', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'A short bio about the user goes here...',
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Follow')),
              ElevatedButton(onPressed: () {}, child: const Text('Message')),
            ],
          ),
        ],
      ),
    );
  }
}

// Challenge 2: Product List Item
class Challenge2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: Image.network(
              'https://via.placeholder.com/100', // placeholder image
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Product Title',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  'A brief description of the item...',
                  style: TextStyle(fontSize: 14),
                ),
                Text(
                  '\$99.99',
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
