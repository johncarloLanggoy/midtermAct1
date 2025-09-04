import 'package:flutter/material.dart';

/* the purpose of this syntax is to import the flutter material design library
widgets and tolls for building a material design UI(google design system)

import - is a dart keyword to include external libraries

package:flutter/material.dart - refers to the material design package include
w/ flutter, containing widgets.


This is essential for building Flutter Apps w/ a standard UI
*/

void main(){
  runApp(const MyApp());
}

/*
The entry point of the flutter app

void main() - main function, the starting point of any Dart program

runApp() - is a flutter that initialize the app and attache the root widget (MyApp) to the screen

const MyApp() - create an instance of the MyApp class, marked as a constant


*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override //indicate this method override the "build" method from StatelessWidget
  Widget build(BuildContext context) {
    return MaterialApp(

    title: 'Act1',
    theme: ThemeData(
          primarySwatch: Colors.blue,
),
    home: const MyHomePage(),
    );
}
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});
  @override
  Widget build(buildContext) {
    return Scaffold(
    appBar: AppBar(
      title: const Text('act1')
    ),
      body: Center(
        child : Column(
          mainAxisAlignment : MainAxisAlignment.center,
          children: [
            Image.network(
            'https://image.tmdb.org/t/p/original/vhnxaQel1CwfcwLtCkTNpSdjte1.jpg',
              width: 400,
              height: 400,
            ),
            const SizedBox(height: 20),
            const Text (
              'NE ZHA 1',
              style: TextStyle(fontSize: 24),
            ),
            const Text (
              'Ne Zha is a Chinese animated film about a boy born with a cursed fate that marks him as a demon.',
              style: TextStyle(fontSize: 24),
            ),
            const Text (
              'Feared by the villagers, he struggles between destiny and choice. In the end, Ne Zha proves that true courage is deciding to',
              style: TextStyle(fontSize: 24),
            ),
            const Text (
              'fight for good and protect others, even when the world is against him.',
              style: TextStyle(fontSize: 24),
            )
          ],
        ),
      ),
    );
  }
}

/*
define as a root widget or main container

class MyApp - declares a custom class that extends StatelessWidget

StatelessWidget - flutter base class for widget that don't change state (static UI)

const MyApp({super.key}); - constructor. w/ super.key passing an optional "key"

parameter to the parent StatelessWidget

Keys are used to identity the widgets uniquely

const - ensure that the constructor create a immutable instance

-----------------------------------------

Widget build(BuildContext context) - provide contextual information about widgets
position in the widget tree

MaterialApp - flutter widget that sets up the apps core structure, include
navigation, theme, home screen.

title: 'Hello Flutter', - sets the app title , visible on the device task switcher

theme: ThemeData(primarySwatch: Colors.blue), - defines the apps visual theme
w/ color blue as the primary color.

home: const MyHomePage(), - sets the home screen to an instance of the homepage widget.
*/