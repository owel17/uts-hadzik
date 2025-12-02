import 'package:flutter/material.dart';
import '../models/contact_model.dart';
import 'package:file_picker/file_picker.dart';

class ContactForm extends StatefulWidget {
  final Function(Contact) onSubmit;
  final Contact? initialData;

  ContactForm({required this.onSubmit, this.initialData});

  @override
  _ContactFormState createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameC = TextEditingController();
  final TextEditingController phoneC = TextEditingController();
  final TextEditingController dateC = TextEditingController();
  final TextEditingController colorC = TextEditingController();

  String? filePath;

  @override
  void initState() {
    if (widget.initialData != null) {
      nameC.text = widget.initialData!.name;
      phoneC.text = widget.initialData!.phone;
      dateC.text = widget.initialData!.date;
      colorC.text = widget.initialData!.color;
      filePath = widget.initialData!.filePath;
    }
    super.initState();
  }

  String? validateName(String? input) {
    if (input == null || input.isEmpty) return "Nama wajib diisi";

    final words = input.split(" ");
    if (words.length < 2) return "Nama minimal 2 kata";

    for (var w in words) {
      if (!RegExp(r"^[A-Z][a-zA-Z]*$").hasMatch(w)) {
        return "Setiap kata harus kapital dan huruf saja";
      }
    }
    return null;
  }

  String? validatePhone(String? input) {
    if (input == null || input.isEmpty) return "Nomor wajib diisi";

    if (!RegExp(r"^[0-9]+$").hasMatch(input)) return "Hanya angka";

    if (input.length < 8 || input.length > 13) {
      return "Panjang 8 - 13 digit";
    }

    if (!input.startsWith("62")) return "Harus mulai dengan 62";

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: nameC,
            decoration: InputDecoration(labelText: "Name"),
            validator: validateName,
          ),
          TextFormField(
            controller: phoneC,
            decoration: InputDecoration(labelText: "Phone Number"),
            validator: validatePhone,
          ),
          TextFormField(
            controller: dateC,
            decoration: InputDecoration(labelText: "Date"),
            validator: (v) =>
                v == null || v.isEmpty ? "Tanggal wajib diisi" : null,
          ),
          TextFormField(
            controller: colorC,
            decoration: InputDecoration(labelText: "Color"),
          ),

          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () async {
              final result = await FilePicker.platform.pickFiles(
                type: FileType.any,
              );
              if (result != null) {
                setState(() {
                  filePath = result.files.single.path!;
                });
              }
            },
            child: Text(filePath == null ? "Pick File" : "File Selected"),
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate() && filePath != null) {
                widget.onSubmit(
                  Contact(
                    name: nameC.text,
                    phone: phoneC.text,
                    date: dateC.text,
                    color: colorC.text,
                    filePath: filePath!,
                  ),
                );
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Form belum lengkap")));
              }
            },
            child: Text("Submit"),
          ),
        ],
      ),
    );
  }
}
