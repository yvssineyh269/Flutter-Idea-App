import 'package:flutter/material.dart';

class CustomTab extends StatelessWidget {
  CustomTab({super.key, this.selected, this.callBack});
  final int? selected;
  final Function? callBack;

  final tabPages = ["Ebooks", "AudioBooks"];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(5),
      ),
      width: width,
      height: 56,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 5),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) => GestureDetector(
          onTap: () => callBack!(index),
          child: Container(
            decoration: BoxDecoration(
              color: selected == index ? Colors.white : Colors.grey[200],
              borderRadius: BorderRadius.circular(5),
            ),
            margin: EdgeInsets.symmetric(vertical: 5),
            alignment: Alignment.center,
            width: (width - 40) / 2 - 10,
            child: Text(tabPages[index]),
          ),
        ),
        separatorBuilder: (_, index) => SizedBox(width: 10),
        itemCount: tabPages.length,
      ),
    );
  }
}
