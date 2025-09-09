import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  static const TextStyle optionStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
  );
  static const List<Widget> _widgetOptions = <Widget>[
    Text('Index 0: Home', style: optionStyle),
    Text('Index 1: Accounts', style: optionStyle),
    Text('Index 2: Settings', style: optionStyle),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        title: Text(
          'SCRIPY',
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Builder(
          builder: (context) {
            return Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
                // IconButton(
                //   icon: const Icon(Icons.menu),
                //   onPressed: () {
                //     Scaffold.of(context).openDrawer();
                //   },
                // ),
              ],
            );
          },
        ),
      ),
      drawer: Drawer(
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        width: 200,
        child: Column(
          // Important: Remove any padding from the ListView.
          children: [
            Padding(padding: EdgeInsetsGeometry.symmetric(vertical: 50)),

            ListTile(
              title: const Text('Home'),
              selected: _selectedIndex == 0,
              onTap: () {
                // Update the state of the app
                _onItemTapped(0);
                // Then close the drawer
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Accounts'),
              selected: _selectedIndex == 1,
              onTap: () {
                // Update the state of the app
                _onItemTapped(1);
                // Then close the drawer
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Settings'),
              selected: _selectedIndex == 2,
              onTap: () {
                // Update the state of the app
                _onItemTapped(2);
                // Then close the drawer
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      backgroundColor: Theme.of(context).primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(30)
              ),
              padding: EdgeInsets.all(8),
              // child: ListView(
              //   // spacing: 8,
              //   children: [
              //     ElevatedButton(onPressed: ()=>{},
              //       child: Text('[USERNAME]'),
              //     ),
              //     ElevatedButton(onPressed: ()=>{},
              //       child: Text('[USERNAME]'),
              //     ),
              //     ElevatedButton(onPressed: ()=>{},
              //       child: Text('[USERNAME]'),
              //     ),
              //   ],
              // ),
              child: TagScroll(),
            ),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(blurRadius: 5)],
              ),
              alignment: Alignment.center,
              child: Column(
                spacing: 20,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        fillColor: Theme.of(context).highlightColor,
                        filled: true,
                        hintText: 'TEMPLATE',
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      readOnly: true,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        fillColor: Theme.of(context).highlightColor,
                        filled: true,
                        hintText: 'OUTPUT EXAMPLE',
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    // child: ElevatedButton(
                    //   onPressed: () => Navigator.push(
                    //     context,
                    //     MaterialPageRoute<void>(
                    //       builder: (context) => const SignInPage(),
                    //     )
                    //   ),
                    //   style: ElevatedButton.styleFrom(
                    //     backgroundColor: Colors.green,
                    //     foregroundColor: Colors.white,
                    //     minimumSize: Size(double.infinity, 50),
                    //     shape: RoundedRectangleBorder(
                    //       borderRadius: BorderRadius.circular(8),
                    //     ),
                    //   ),
                    //   child: Text('SIGN IN'),
                    // ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TagScroll extends StatefulWidget {
  const TagScroll({super.key});

  @override
  State<TagScroll> createState() => _TagScrollState();
}

class _TagScrollState extends State<TagScroll> {
  final List<String> tags = <String>['[USERNAME]', '[PASSWORD]', '[REGION]','[SKINS]'];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(8),
        itemCount: tags.length,
        itemBuilder: (BuildContext context, int index) {
          return ElevatedButton(onPressed: ()=>{},
            child: Text(tags[index]),
          );
        }
    );
  }
}
