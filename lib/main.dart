import 'package:flutter/material.dart';

void main() {
  runApp(const FitTrackApp());
}

class FitTrackApp extends StatelessWidget {
  const FitTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitTrack - სპორტული აპლიკაცია',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const SportListScreen(),
    );
  }
}

class UserProfile {
  final String id;
  final String firstName;
  final String lastName;
  final int age;
  final double weight;

  UserProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.weight,
  });
}

class SportListScreen extends StatefulWidget {
  const SportListScreen({super.key});

  @override
  State<SportListScreen> createState() => _SportListScreenState();
}

class _SportListScreenState extends State<SportListScreen> {
  final List<UserProfile> _users = [
    UserProfile(id: '1', firstName: 'გიორგი', lastName: 'ბერიძე', age: 25, weight: 80.5),
    UserProfile(id: '2', firstName: 'ანა', lastName: 'მემანიშვილი', age: 22, weight: 55.0),
  ];

  void _deleteUser(String id) {
    setState(() {
      _users.removeWhere((user) => user.id == id);
    });
  }

  void _addUser(UserProfile newUser) {
    setState(() {
      _users.add(newUser);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWideScreen = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FitTrack - მომხმარებლები'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: _users.isEmpty
            ? const Center(child: Text('მონაცემები ცარიელია'))
            : ListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: isWideScreen ? screenWidth * 0.2 : 10,
                  vertical: 10,
                ),
                itemCount: _users.length,
                itemBuilder: (ctx, index) {
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                        child: Text(_users[index].firstName[0]),
                      ),
                      title: Text('${_users[index].firstName} ${_users[index].lastName}'),
                      subtitle: Text('ასაკი: ${_users[index].age} | წონა: ${_users[index].weight} კგ'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => _deleteUser(_users[index].id),
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AddActivityScreen(onAdd: _addUser),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddActivityScreen extends StatefulWidget {
  final Function(UserProfile) onAdd;

  const AddActivityScreen({super.key, required this.onAdd});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _submitData() {
    final name = _firstNameController.text;
    final surname = _lastNameController.text;
    final age = int.tryParse(_ageController.text) ?? 0;
    final weight = double.tryParse(_weightController.text) ?? 0.0;

    if (name.isEmpty || surname.isEmpty || age <= 0 || weight <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('გთხოვთ შეავსოთ ყველა ველი სწორად')),
      );
      return;
    }

    widget.onAdd(
      UserProfile(
        id: DateTime.now().toString(),
        firstName: name,
        lastName: surname,
        age: age,
        weight: weight,
      ),
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('მონაცემების დამატება')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: LayoutBuilder(builder: (context, constraints) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  TextField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'სახელი',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'გვარი',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _ageController,
                    decoration: const InputDecoration(
                      labelText: 'ასაკი',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _weightController,
                    decoration: const InputDecoration(
                      labelText: 'წონა (კგ)',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _submitData,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(constraints.maxWidth, 55),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('მონაცემის შენახვა', style: TextStyle(fontSize: 16)),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
