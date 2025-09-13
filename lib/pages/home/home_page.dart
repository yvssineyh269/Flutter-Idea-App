import 'package:flutter/material.dart';
import 'package:idea_for_app/pages/widgets/custom_tab.dart';
import 'package:idea_for_app/pages/widgets/ebook_staggered_gridview.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int tabIndex = 0;
  final pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          CustomTab(
            selected: tabIndex,
            callBack: (int index) {
              setState(() {
                tabIndex = index;
              });
              pageController.jumpToPage(index);
            },
          ),
          // Ajoutez ici le PageView si nécessaire
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: (index) {
                setState(() {
                  tabIndex = index;
                });
              },
              children: [
                SizedBox(height: 10),
                // Page pour Ebooks
                EbookStaggeredGridview(),
                // Page pour AudioBooks
                EbookStaggeredGridview(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Text("All books"),
      centerTitle: true,
    );
  }
}