class BookModel {
  String type;
  String name;
  String publisher;
  DateTime date;
  String coverUrl;
  num price;
  num ratings;
  String review;
  num height;

  BookModel({
    required this.type,
    required this.name,
    required this.publisher,
    required this.date,
    required this.coverUrl,
    required this.price,
    required this.ratings,
    required this.review,
    required this.height,
  });

  // Méthode pour générer une liste de 6 livres
  static List<BookModel> generateBooks() {
    return [
      BookModel(
        type: "fiction",
        name: "The Silent Ocean",
        publisher: "Penguin Books",
        date: DateTime(2023, 5, 15),
        coverUrl: "https://github.com/Rea2er/flutter-ebook-app-starter/blob/main/assets/images/book1.jpeg?raw=true",
        price: 1245,
        ratings: 4.3,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 220.0,
      ),
      BookModel(
        type: "science",
        name: "Quantum Mysteries",
        publisher: "MIT Press",
        date: DateTime(2024, 2, 8),
        coverUrl: "https://github.com/Rea2er/flutter-ebook-app-starter/blob/main/assets/images/book2.jpeg?raw=true",
        price: 892,
        ratings: 4.7,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 240.0,
      ),
      BookModel(
        type: "biography",
        name: "Steve Jobs: The Visionary",
        publisher: "Simon & Schuster",
        date: DateTime(2022, 11, 20),
        coverUrl: "https://github.com/Rea2er/flutter-ebook-app-starter/blob/main/assets/images/book6.jpeg?raw=true",
        price: 2156,
        ratings: 4.6,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 235.0,
      ),
      BookModel(
        type: "romance",
        name: "Love in Paris",
        publisher: "Harlequin",
        date: DateTime(2023, 8, 12),
        coverUrl: "https://github.com/Rea2er/flutter-ebook-app-starter/blob/main/assets/images/book3.jpeg?raw=true",
        price: 1567,
        ratings: 4.2,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 210.0,
      ),
      BookModel(
        type: "thriller",
        name: "The Dark Algorithm",
        publisher: "HarperCollins",
        date: DateTime(2024, 1, 3),
        coverUrl: "https://github.com/Rea2er/flutter-ebook-app-starter/blob/main/assets/images/book4.jpeg?raw=true",
        price: 1834,
        ratings: 4.4,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 225.0,
      ),
      BookModel(
        type: "history",
        name: "Ancient Civilizations",
        publisher: "Oxford Press",
        date: DateTime(2023, 9, 25),
        coverUrl: "https://covers.feedbooks.net/item/3845623.jpg?size=large&t=1612891351",
        price: 976,
        ratings: 4.1,
        review: "Lorem ipsum dolor sit amet, consectetur adipiscing elit.Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
        height: 250.0,
      ),
    ];
  }

  // Méthode pour générer des audiobooks
  static List<BookModel> generateAudioBooks() {
    return [
      BookModel(
        type: "self-help",
        name: "Mindful Living",
        publisher: "Audible Studios",
        date: DateTime(2023, 6, 10),
        coverUrl: "",
        price: 1423,
        ratings: 4.5,
        review: "Narrated beautifully, life-changing content",
        height: 200.0,
      ),
      BookModel(
        type: "mystery",
        name: "The Whispered Secret",
        publisher: "Blackstone Audio",
        date: DateTime(2024, 3, 18),
        coverUrl: "https://covers.feedbooks.net/item/3644087.jpg?size=large&t=1605023856",
        price: 1876,
        ratings: 4.8,
        review: "Excellent narration keeps you on edge",
        height: 215.0,
      ),
      BookModel(
        type: "fantasy",
        name: "Dragon's Realm",
        publisher: "Tantor Audio",
        date: DateTime(2023, 12, 5),
        coverUrl: "https://covers.feedbooks.net/item/2278643.jpg?size=large&t=1515512498",
        price: 2234,
        ratings: 4.6,
        review: "Epic fantasy with immersive sound effects",
        height: 230.0,
      ),
      BookModel(
        type: "business",
        name: "The Startup Mindset",
        publisher: "Brilliance Audio",
        date: DateTime(2023, 7, 22),
        coverUrl: "https://covers.feedbooks.net/item/4783929.jpg?size=large&t=1741946285",
        price: 1345,
        ratings: 4.3,
        review: "Essential listening for entrepreneurs",
        height: 205.0,
      ),
    ];
  }
}


