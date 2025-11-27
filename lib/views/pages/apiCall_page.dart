import 'package:flutter/material.dart';
import 'package:flutter_app/data/api.dart';
import 'package:flutter_app/views/widgets/hero_widget.dart';

class ApicallPage extends StatefulWidget {
  const ApicallPage({super.key});

  @override
  State<ApicallPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ApicallPage> {
  late Future<Album> futureAlbum;

  @override
  void initState() {
    futureAlbum = fetchAlbum();
    print("data from api: $futureAlbum");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Fetch Data Example")),
      body: FutureBuilder(
        future: futureAlbum,
        builder: (context, AsyncSnapshot snapshot) {
          Widget widget;
          if (snapshot.connectionState == ConnectionState.waiting) {
            widget = Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            final album = snapshot.data!;
            widget = Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(children: [HeroWidget(title: '${album.title}')]),
            );
          } else {
            widget = Center(child: Text("Error"));
          }
          return widget;
        },
      ),
    );
  }
}
