enum AuthType { login, register }

extension AuthTypeExtension on AuthType {
  String get title {
    switch (this) {
      case AuthType.login:
        return 'Welcome back';
      case AuthType.register:
        return 'Sign Up';
    }
  }

  String get description {
    switch (this) {
      case AuthType.login:
        return 'Sign to your account';
      case AuthType.register:
        return 'Create account and choose favorite menu';
    }
  }

  String get titleButton {
    switch (this) {
      case AuthType.login:
        return 'Login';
      case AuthType.register:
        return 'Register';
    }
  }

  String get buttonTitle {
    switch (this) {
      case AuthType.login:
        return 'Don’t have an account? ';
      case AuthType.register:
        return 'Have an account? ';
    }
  }

  String get buttonActionTitle {
    switch (this) {
      case AuthType.login:
        return 'Sign up';
      case AuthType.register:
        return 'Sign in';
    }
  }
}
