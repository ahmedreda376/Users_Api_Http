import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/news_services.dart';

class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getNews(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            var data = snapshot.data;
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return
                Card(
                  child: Column(
                    children: [
                      Text("Your Name is : ${data![index].name}"),
                      Text("Your Age is : ${data[index].age.toString()}"),
                      Text('Your Id is : ${data[index].id.toString()}'),
                      Text("Your Username is : ${data[index].username}"),
                      Text('Your Email is : ${data[index].email}'),
                      Text('Your Password is : ${data[index].password}'),
                    ],
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Something Went Wrong!'));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
