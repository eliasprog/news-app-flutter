class Suggestion {
  final String title;

  Suggestion({
    required this.title
  });

  static List<Suggestion> getSuggestions() {
    return [
      Suggestion(title: "All"),
      Suggestion(title: "Politic"),
      Suggestion(title: "Sport"),
      Suggestion(title: "Education"),
      Suggestion(title: "Economy"),
      Suggestion(title: "Technology"),
    ];
  }
}