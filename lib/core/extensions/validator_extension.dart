final ATLEAST_ONE_UPPERCASE_CHARACTER_PATTERN = r'[A-Za-z]';
final ATLEAST_ONE_NUMBER_PATTERN = r'[0-9]';

extension ValidatorExtension on String {
  bool get isValidMinLengthPassword {
    return length >= 8;
  }

  bool get hasAtLeastOneUppercaseCharacter {
    return RegExp(ATLEAST_ONE_UPPERCASE_CHARACTER_PATTERN).hasMatch(this);
  }

  bool get hasAtLeastOneNumber {
    return RegExp(ATLEAST_ONE_NUMBER_PATTERN).hasMatch(this);
  }
}
