import 'package:flutter/material.dart';
import 'package:idea_for_app/constants/app_colors.dart';
import 'package:idea_for_app/models/book_model.dart';
import 'package:intl/intl.dart';

class BookDetailPage extends StatelessWidget {
  const BookDetailPage(
      {super.key, required this.bookModel, this.isSelected = false});

  final BookModel bookModel;

  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Détail du livre",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BookDetailHeader(bookModel: bookModel),
            BookDetailCover(bookModel: bookModel, isSelected: isSelected),
            BookDetailFooter(bookModel: bookModel)
          ],
        ),
      ),
    );
  }
}

class BookDetailFooter extends StatelessWidget {
  const BookDetailFooter({
    super.key,
    required this.bookModel,
  });

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildStar(),
                  const SizedBox(width: 5),
                  Text(
                    "${bookModel.ratings}",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              RichText(
                  text: TextSpan(children: [
                TextSpan(
                  text: "${bookModel.price} ",
                  style: TextStyle(
                    fontSize: 26,
                    color: AppColors.bgColor,
                  ),
                ),
                TextSpan(
                    text: "franc",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ))
              ]))
            ],
          ),
          SizedBox(height: 8),
          Text(
            "D'évaluations sur Somaa",
            style: TextStyle(color: Colors.grey),
          ),
          SizedBox(height: 16),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: bookModel.review,
                  style: TextStyle(
                    color: AppColors.bgColor,
                    fontSize: 16,
                    height: 1.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _buildStar() {
  final List<Color> colors = [
    Colors.amber
  ]; // tu peux mettre plusieurs couleurs ici
  return Row(
    children: [
      ...colors.map(
        (e) => Icon(
          Icons.star,
          size: 14.5,
          color: e,
        ),
      ),
    ],
  );
}

class BookDetailCover extends StatelessWidget {
  const BookDetailCover({
    super.key,
    required this.bookModel,
    required this.isSelected,
  });

  final BookModel bookModel;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      padding: EdgeInsets.only(left: 20),
      height: 250,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.only(left: 50),
            width: MediaQuery.of(context).size.width - 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
              color: Colors.grey[200],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(50),
                bottomLeft: Radius.circular(50),
              ),
              child: Image(
                image: NetworkImage(bookModel.coverUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Solution 2: Row dans un Positioned pour un alignement flexible
          Positioned(
            right: 20,
            bottom: 20,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // ton action ici
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange, // couleur du bouton
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100), // arrondi
                    ),
                    padding:
                        const EdgeInsets.all(12), // taille interne du bouton
                    elevation: 4, // ombre
                  ),
                  child: Icon(
                    Icons.bookmark,
                    color: isSelected ? Colors.deepOrange : Colors.white,
                    size: 25,
                  ),
                ),
                SizedBox(width: 10), // Espacement entre les boutons
                ElevatedButton.icon(
                  onPressed: () {
                    // ton action ici
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.bgColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    elevation: 4,
                  ),
                  icon: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 25,
                  ),
                  label: const Text(
                    "Commencer à lire",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BookDetailHeader extends StatelessWidget {
  const BookDetailHeader({
    super.key,
    required this.bookModel,
  });

  final BookModel bookModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bookModel.type.toUpperCase(),
            style: TextStyle(
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10),
          Text(
            bookModel.name,
            style: TextStyle(
              color: AppColors.bgColor,
              fontSize: 22,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                  text: TextSpan(children: [
                TextSpan(
                  text: "Publié par: ",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                TextSpan(
                    text: bookModel.publisher,
                    style: TextStyle(
                      color: AppColors.bgColor,
                      fontWeight: FontWeight.w500,
                    ))
              ])),
              Text(
                DateFormat.yMMMd().format(bookModel.date),
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
