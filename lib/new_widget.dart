import 'package:flutter/material.dart';

class NewWidget extends StatelessWidget {
  const NewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    const barCol = Colors.blueAccent;
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu, color: barCol),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Icon(Icons.search, color: barCol),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Icon(Icons.add_circle, color: barCol),
          ),
        ],
      ),
      body: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Text(
                  "Inbox",
                  style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          FirstListTile(
            date: "Jun 4, 2019 at 2:00 PM",
            titre: "dentist",
            texteRond: "9d",
            couleurRond: Colors.redAccent,
          ),
        ],
      ),
    );
  }
}

class FirstListTile extends StatelessWidget {
  final String titre;
  final String date;
  final String texteRond;
  final Color couleurRond;

  const FirstListTile({
    super.key,
    required this.titre,
    required this.date,
    required this.texteRond,
    required this.couleurRond,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: couleurRond,
        child: Text(texteRond,style: TextStyle(color: Colors.white),),
      ),
      title: Text(titre, style: TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(date),
    );
  }
}
