import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart';

class Address {
  final String line1;
  final String line2;

  Address({required this.line1, required this.line2});

  Map<String, dynamic> toJson() => {
        'line1': line1,
        'line2': line2,
      };

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        line1: json['line1'] as String,
        line2: json['line2'] as String,
      );
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _email;
  List<Address> _addresses = [];
  final _line1Ctrl = TextEditingController();
  final _line2Ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<SharedPreferences> _prefs() => SharedPreferences.getInstance();

  Future<void> _loadData() async {
    final prefs = await _prefs();
    final email = prefs.getString(kKeyLoggedInEmail);
    if (email == null) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
      return;
    }
    _email = email;

    final raw = prefs.getString(addressesKey(email));
    List<Address> list = [];
    if (raw != null) {
      final decoded = jsonDecode(raw) as List;
      list = decoded.map((e) => Address.fromJson(e)).toList();
    }

    if (!mounted) return;
    setState(() {
      _addresses = list;
    });
  }

  Future<void> _saveAddresses() async {
    if (_email == null) return;
    final prefs = await _prefs();
    final raw = jsonEncode(_addresses.map((e) => e.toJson()).toList());
    await prefs.setString(addressesKey(_email!), raw);
  }

  Future<void> _addAddress() async {
    final line1 = _line1Ctrl.text.trim();
    final line2 = _line2Ctrl.text.trim();
    if (line1.isEmpty || line2.isEmpty) return;

    setState(() {
      _addresses.add(Address(line1: line1, line2: line2));
      _line1Ctrl.clear();
      _line2Ctrl.clear();
    });
    await _saveAddresses();
  }

  Future<void> _logout() async {
    final prefs = await _prefs();
    await prefs.remove(kKeyLoggedInEmail);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  void dispose() {
    _line1Ctrl.dispose();
    _line2Ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final email = _email;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Addresses'),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (email != null)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Logged in as $email',
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            const SizedBox(height: 12),
            TextField(
              controller: _line1Ctrl,
              decoration: const InputDecoration(
                labelText: 'Address Line 1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _line2Ctrl,
              decoration: const InputDecoration(
                labelText: 'Address Line 2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _addAddress,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
              ),
              child: const Text('Done'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _addresses.isEmpty
                  ? const Center(child: Text('No addresses yet.'))
                  : ListView.builder(
                      itemCount: _addresses.length,
                      itemBuilder: (context, index) {
                        final a = _addresses[index];
                        return Card(
                          child: ListTile(
                            leading: const Icon(Icons.home),
                            title: Text(a.line1),
                            subtitle: Text(a.line2),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

