import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:idea_for_app/models/book_model.dart';

import 'book_item.dart';

class EbookStaggeredGridview extends StatelessWidget {
  EbookStaggeredGridview({
    super.key,
    this.selected,
    this.pageController,
    this.callBack
  });

  final int? selected;
  final PageController? pageController;
  final void Function(int)? callBack;

  final ebookList = BookModel.generateBooks();
  final audiobookList = BookModel.generateAudioBooks();

  @override
  Widget build(BuildContext context) {

    return PageView(
      controller: pageController,
      onPageChanged: (index) {
        callBack!(index);
      },
      children: [
        // Page 1: Ebooks
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 10),
              Expanded(
                child: StaggeredGridView.countBuilder(
                  shrinkWrap: false,
                  physics: const AlwaysScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  crossAxisCount: 4,
                  itemCount: ebookList.length,
                  itemBuilder: (_, index) {
                    return BookItem(bookModel: ebookList[index]);
                  },
                  staggeredTileBuilder: (_) => StaggeredTile.fit(2),
                ),
              ),
            ],
          ),
        ),
        // Page 2: AudioBooks
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 10),
              Expanded(
                child: StaggeredGridView.countBuilder(
                  shrinkWrap: false,
                  physics: const AlwaysScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  crossAxisCount: 4,
                  itemCount: audiobookList.length,
                  itemBuilder: (_, index) {
                    return BookItem(bookModel: audiobookList[index]);
                  },
                  staggeredTileBuilder: (_) => StaggeredTile.fit(2),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}