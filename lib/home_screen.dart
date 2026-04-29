import 'package:flutter/material.dart';
import 'package:your_show/videos.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Show",style: TextStyle(color: Colors.deepPurple,
        fontWeight: FontWeight.bold,
        fontSize: 25),),
        actions: [
          Icon(Icons.search),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal:  20),
            child: Icon(Icons.notifications),
          )],
      ),
      body: ListView.builder(
        shrinkWrap: true,
          itemCount: videos.length,
          itemBuilder: (context,index){

        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Card(
            elevation: 15,
            child: Column(
              children: [
                YoutubePlayer(controller: YoutubePlayerController(
                    initialVideoId: videos[index]["id"],
                flags: YoutubePlayerFlags(
                  autoPlay: false,
                  mute: false
                ))),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical:  10),
                  child: Text(videos[index]["title"],
                    style: TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 20),),
                ),

              ],
            ),
          ),
        );
      }),
    );
  }
}
