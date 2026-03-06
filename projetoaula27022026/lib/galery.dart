import 'package:flutter/material.dart';

class Galery extends StatefulWidget {
  const Galery({super.key});

  @override
  State<Galery> createState() => _GaleryState();
}

class _GaleryState extends State<Galery> {
  Widget montarImagem(String caminho) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(10),
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Image.asset(caminho).image,
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.all(Radius.circular(20)),
              border: Border.all(color: Colors.cyan, width: 1),
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 10,
          child: Icon(Icons.star, color: Colors.yellow),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Galeria')),
          actions: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Badge(label: Text("2"), child: Icon(Icons.inbox)),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
          ],
        ),
        body: Center(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    montarImagem("assets/images/r.jpg"),
                    montarImagem("assets/images/s.jpg"),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    montarImagem("assets/images/t.png"),
                    montarImagem("assets/images/u.jpg"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
