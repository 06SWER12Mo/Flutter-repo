import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      home: const FlutterFormDemo(),
    );
  }
}

class FlutterFormDemo extends StatefulWidget {
  const FlutterFormDemo({super.key});

  @override
  State<FlutterFormDemo> createState() => _FlutterFormDemoState();
}

class _FlutterFormDemoState extends State<FlutterFormDemo> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _passController = TextEditingController();
  Color _passwordStatusColor = Colors.red;
  
  bool _rememberMe = false;
  String _gender = 'Male';
  String? _selectedCountry;
  double _age = 18;
  DateTime? _selectedDate;

  void _checkPasswordStrength(String value) {
    setState(() {
      if (value.isEmpty) {
        _passwordStatusColor = Colors.red;
      } else if (value.length < 6) {
        _passwordStatusColor = Colors.orange;
      } else if (RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])').hasMatch(value)) {
        _passwordStatusColor = Colors.green;
      } else {
        _passwordStatusColor = Colors.blue;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to Ayyad Flutter App!')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                decoration: const InputDecoration(hintText: 'Username'),
                validator: (val) => val!.isEmpty ? 'Please enter a username' : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                controller: _passController,
                obscureText: true,
                onChanged: _checkPasswordStrength,
                decoration: InputDecoration(
                  hintText: 'Password',
                  helperText: 'Weak (Red) -> Average (Orange) -> Good (Blue) -> Solid (Green)',
                
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: _passwordStatusColor, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: _passwordStatusColor, width: 2),
                  ),
                ),
                validator: (val) => val!.isEmpty ? 'Password is required' : null,
              ),
              const SizedBox(height: 15),

              TextFormField(
                decoration: const InputDecoration(hintText: 'Email'),
                validator: (val) {
                  if (val!.isEmpty) return 'Email is required';
                  if (!val.contains('@')) return 'Enter a valid email';
                  return null;
                },
              ),
              
              const SizedBox(height: 10),
              CheckboxListTile(
                title: const Text("Remember me"),
                value: _rememberMe,
                onChanged: (val) => setState(() => _rememberMe = val!),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Text('Gender:'),
              ),
              Row(
                children: [
                  Radio(value: 'Male', groupValue: _gender, onChanged: (v) => setState(() => _gender = v!)),
                  const Text('Male'),
                  Radio(value: 'Female', groupValue: _gender, onChanged: (v) => setState(() => _gender = v!)),
                  const Text('Female'),
                ],
              ),

              DropdownButtonFormField<String>(
                decoration: const InputDecoration(hintText: 'Country'),
                value: _selectedCountry,
                items: ['Palestine', 'Syria', 'Lebanon', 'Jordan'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (val) => setState(() => _selectedCountry = val),
                validator: (val) => val == null ? 'Please select a country' : null,
              ),

              const SizedBox(height: 20),
              Text('Age: ${_age.round()}'),
              Slider(
                value: _age,
                min: 12, max: 100,
                onChanged: (v) => setState(() => _age = v),
              ),

              InkWell(
                onTap: () async {
                  final p = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2030));
                  if (p != null) setState(() => _selectedDate = p);
                },
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Select Date',
                  
                    errorText: _selectedDate == null ? 'Required' : null,
                  ),
                  child: Text(_selectedDate == null ? 'No date selected' : "${_selectedDate!.toLocal()}".split(' ')[0]),
                ),
              ),

              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
          
                    if (_formKey.currentState!.validate() && _selectedDate != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Form Submitted Successfully!')),
                      );
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}