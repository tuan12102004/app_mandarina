enum HanCharacterType {
  pictograph,
  simple_ideogram,
  compound_ideogram,
  phonosemantic_compound,
  derivative_cognate,
  phonetic_loan,
}

extension HanCharacterTypeExtension on HanCharacterType {
  String get displayName {
    switch (this) {
      case HanCharacterType.pictograph:
        return 'Tượng hình';
      case HanCharacterType.simple_ideogram:
        return 'Chỉ sự';
      case HanCharacterType.compound_ideogram:
        return 'Hội ý';
      case HanCharacterType.phonosemantic_compound:
        return 'Hình thanh';
      case HanCharacterType.derivative_cognate:
        return 'Chuyển chú';
      case HanCharacterType.phonetic_loan:
        return 'Giả tá';
    }
  }
}
