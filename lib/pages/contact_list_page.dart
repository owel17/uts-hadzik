import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import '../widgets/contact_form.dart';

class ContactListPage extends StatefulWidget {
  @override
  State<ContactListPage> createState() => _ContactListPageState();
}

class _ContactListPageState extends State<ContactListPage> {
  List<Contact> contacts = [];

  void addContact(Contact c) {
    setState(() {
      contacts.add(c);
    });
  }

  void updateContact(int index, Contact c) {
    setState(() {
      contacts[index] = c;
    });
  }

  void deleteContact(int index) {
    setState(() {
      contacts.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Contacts")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: ContactForm(onSubmit: addContact),
            ),
          );
        },
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (_, i) {
          final c = contacts[i];
          return Card(
            child: ListTile(
              title: Text(c.name),
              subtitle: Text(
                "Phone: ${c.phone}\nDate: ${c.date}\nColor: ${c.color}\nFile: ${c.filePath}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => Padding(
                          padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom,
                          ),
                          child: ContactForm(
                            initialData: c,
                            onSubmit: (newData) {
                              updateContact(i, newData);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => deleteContact(i),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
