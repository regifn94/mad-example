import 'dart:convert';
import 'package:ecommerce/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UsersPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  static final Uri _usersUrl = Uri.parse(
    'https://jsonplaceholder.typicode.com/users',
  );
  late Future<List<User>> _usersFuture;
  Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(
        _usersUrl,
        headers: {'User-Agent': 'Mozilla/5.0', 'Accept': 'application/json'},
      );

      print('STATUS: ${response.statusCode}');

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      } else {
        throw Exception('Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('ERROR: $e');
      throw Exception(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    _usersFuture = fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users DTO')),
      body: FutureBuilder<List<User>>(
        future: _usersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final users = snapshot.data!;
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return Card(
                margin: EdgeInsets.all(8),
                child: ListTile(
                  leading: CircleAvatar(child: Text(user.id.toString())),
                  title: Text(user.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.email),
                      Text(user.address.city),
                      Text(user.company.name),
                    ],
                  ),
                  isThreeLine: true,
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(user.name),
                        content: Text(
                          'Username: ${user.username}\n'
                          'Email: ${user.email}\n'
                          'Phone: ${user.phone}\n'
                          'Website: ${user.website}\n\n'
                          'City: ${user.address.city}\n'
                          'Street: ${user.address.street}\n\n'
                          'Company: ${user.company.name}',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
