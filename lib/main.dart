import 'package:flutter/material.dart';
import 'email.dart';

void main(){
  runApp(const GmailApp());
}

class GmailApp extends StatelessWidget{
  const GmailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return
        MaterialApp(
          theme: ThemeData.dark(),
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            drawer: const Drawer(),
            body: SafeArea(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 51, 51, 51),
                      borderRadius: BorderRadius.circular(30)),
                  padding: EdgeInsets.all(12),
                  margin: EdgeInsets.all(12),
                  child: Row(children: [
                    Builder(builder: (context){
                      return IconButton(onPressed: () {Scaffold.of(context).openDrawer();}, icon: const Icon(Icons.menu));
                    }),
                    Expanded(child: Center(child: Text("Search your Email", style: TextStyle(color: Colors.white, fontSize: 18)))),
                    CircleAvatar(backgroundColor: Colors.deepOrange, child: Text("S"),)
                  ]),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text("Primary", style: TextStyle(fontSize: 16),),
                ),
                Expanded(child: ListView.builder(
                  itemCount: emails.length,
                  itemBuilder: (context, index){
                    final email = emails[index];
                    return ListTile(
                      leading: CircleAvatar(child: Text(email["sender"]![0]),),
                      title: Text(email["sender"]!),
                      subtitle: Text(email["subject"]!),
                      trailing: Text(email["date"]!),
                    );
                  },
                ),
                ),
              ]),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            floatingActionButton: FloatingActionButton.extended(
                  onPressed: (){},
                  icon: Icon(Icons.edit),
                  label: const Text("Compose"),
                ),
            bottomNavigationBar: BottomNavigationBar(
                    items: const [
                      BottomNavigationBarItem(icon: Icon(Icons.mail), label:"Mail"),
                      BottomNavigationBarItem(icon: Icon(Icons.video_call), label: "Video Call")]
                ),
          ),
        );
  }
}
