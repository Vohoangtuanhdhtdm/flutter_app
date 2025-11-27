import 'package:flutter/material.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key, required this.title});

  final String title;

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  TextEditingController usernameController = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? valueDropdown = "el3";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),

          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Snackbar"),
                      duration: Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Open Snackbar'),
              ),
              Divider(color: Colors.amber, thickness: 0.9, endIndent: 100.0),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text('Alert Title'),
                        content: Text('Alert Content'),
                        actions: [
                          OutlinedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Open Alert (Dialog)'),
              ),
              DropdownButton(
                value: valueDropdown,
                items: [
                  DropdownMenuItem(value: "el1", child: Text("số 1")),
                  DropdownMenuItem(value: "el2", child: Text("số 2")),
                  DropdownMenuItem(value: "el3", child: Text("số 3")),
                ],
                onChanged: (String? value) {
                  setState(() {
                    valueDropdown = value;
                  });
                },
              ),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
                onEditingComplete: () {
                  setState(() {}); // tự rebuild để hiển thị tên mới
                },
              ),
              Text(usernameController.text),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Handle button press
                },
                child: const Text('Edit Setting'),
              ),
              Checkbox.adaptive(
                // tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),
              CheckboxListTile(
                // tristate: true,
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
                title: const Text('Accept Terms'),
              ),
              Text('Trạng thái hiện tại: $isChecked'),
              Switch(
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),
              SwitchListTile.adaptive(
                // adaptive tự chọn kiểu switch phù hợp với nền tảng
                value: isSwitched,
                onChanged: (value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
                title: const Text('Enable Notifications'),
              ),
              Slider(
                value: sliderValue,
                max: 100,
                divisions: 10,
                // label: sliderValue.round().toString(),
                onChanged: (value) {
                  setState(() {
                    sliderValue = value;
                  });
                  print('Slider value: $sliderValue');
                },
              ),
              InkWell(
                splashColor: Colors.blue,
                // Dùng để 'bắt' các cử chỉ của user (chạm, kéo, vuốt,..) có hiệu ứng splash
                onTap: () {
                  print("image selected!");
                },
                child: Container(
                  height: 50.0,
                  width: double.infinity,
                  color: Colors.white24,
                ),
              ),
              ElevatedButton(
                onPressed: () => print("Click"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: Text("Click me!"),
              ),
              ElevatedButton(
                onPressed: () => print("Click"),
                child: Text("Normal Button"),
              ),
              FilledButton(
                onPressed: () => print("Click"),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: Text(" Filled Button"),
              ),
              TextButton(
                onPressed: () => print("Click"),
                child: Text("Text Button"),
              ),
              OutlinedButton(
                onPressed: () => print("Click"),
                child: Text("Text Button"),
              ),
              CloseButton(),
              BackButton(),
            ],
          ),
        ),
      ),
    );
  }
}
