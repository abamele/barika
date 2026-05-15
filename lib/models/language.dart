class Language {
  final int id;
  final String name;
  final String flag;
  final String languageCode;

  Language(this.id, this.flag, this.name, this.languageCode);

  static List<Language> languageList() {
    return <Language>[
      Language(1, "us", "English", "en"),
      Language(2, "fr", "French", "fr"),
      Language(3, "sa", "Arabic", "ar"),
      Language(4, "tr", "Turkish", "tr")
    ];
  }
}