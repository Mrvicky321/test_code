import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_provider.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomeScreen({super.key, required this.onToggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var forKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<Homeprovider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: Text("CRUD")),
        actions: [
          IconButton(onPressed: widget.onToggleTheme, icon: Icon(Icons.brightness_medium))
        ],
      ),
      body: Padding(
        padding:  EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: provider.textController,
              decoration: InputDecoration(
                label:  Text("Enter Data",),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 20), // List View
            Expanded(
              child: Consumer<Homeprovider>(
                builder: (context, value, child) => ListView.builder(
                  itemCount: value.listData.length,
                  itemBuilder: (context, index) {
                    return Card(

                      child: ListTile(
                        title: Text(value.listData[index]),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon:  Icon(Icons.edit, color: Colors.orange),
                              onPressed: () {
                                provider.editText(index, context);
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                provider.deleted(index);
                                showDialog(context: context, builder: (context) {
                                  return AboutDialog(
                                  );
                                },);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueAccent,
        onPressed: () {
          provider.addData();
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}