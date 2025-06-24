
import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:deep_link/details_Screen_wihid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final appLinks =  AppLinks();
  var deepId = "";
var urlLocal ;

  void initState() {
    super.initState();

    // স্ট্রিম সাবস্ক্রাইব করা হচ্ছে
appLinks.uriLinkStream.listen((uri) {
  urlLocal = uri.toString();
  print("Full URL: ${uri.toString()}");
      if (uri.toString().contains('id')) {
        final id = uri.queryParameters['id'];
        deepId = id.toString();

        // Navigator.push(
        //     context,
        //     MaterialPageRoute(
        //         builder: (context) => DetailsScreenWihid(deepId: deepId.toString())
        //     )
        // );
        print("idddd===>${id}");
      }
    });

    // appLinkSubscription প্রিন্ট করা
;
  }

  // Function to copy the URL to clipboard
  void _copyToClipboard() {
    if (urlLocal != null) {
      Clipboard.setData(ClipboardData(text: urlLocal));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('URL copied to clipboard')),
      );
      print("URL copied: $urlLocal");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No URL available to copy')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    print("deepID ${deepId}");
    print("link ${urlLocal}");
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Deep link"),),
      body: Center(
        child: GestureDetector(
          onTap: _copyToClipboard,
          child: Icon(
            Icons.copy,  // Using the built-in 'copy' icon
            size: 100,   // Adjust size as needed
            color: Colors.black,  // Customize color
          ),
        ),
      ),
    );

  }
}
