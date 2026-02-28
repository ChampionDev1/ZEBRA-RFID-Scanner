class AppStrings {
  AppStrings._();
  
  // App info
  static const String appName = "RFID Scanner";
}

// Login page
class LoginStrings {
  LoginStrings._();
  static const String title = 'Login';
  static const String emailLabel = 'Email';
  static const String passwordLabel = 'Password';
  static const String loginButton = 'Login';
  static const String placeholderEmail = 'Enter your email';
  static const String placeholderPassword = 'Enter your password';
  static const String validationEmailRequired = 'Email is required';
  static const String validationPasswordRequired = 'Password is required';
  static const String loginFailed = 'Login failed. Please try again.';
  static const String or = "OR";
  static const String loginWithGoogleButton = 'Continue With Google';
  static const String forgotPassword = "Forgot Password?";
}

// Reset password
class ResetPasswordStrings {
  ResetPasswordStrings._();
  static const String title = 'Reset Password';
}

// 2FA page
class TwoFAStrings {
  TwoFAStrings._();
  static const String title = '2FA';
  static const String optionSmsTitle = 'SMS';
  static const String optionSmsDesc = 'Authentication with SMS code';
  static const String optionGoogleAuthTitle = 'Google Authenticator';
  static const String optionGoogleAuthDesc = 'Authentication with Google';
}

// Audit page
class AuditStrings {
  AuditStrings._();
  static const String title = 'Scheduled Audits';
  static const String subTitle = 'Audits assigned to you';
  static const String noData = 'No scheduled audits';
  static const String auditStatusDelayed = 'Delayed';
  static const String auditStatusPaused = 'Completed XX%';
  static const String auditStatusInQueue = 'In Queue';
  static const String buttonTextStart = 'Start';
  static const String buttonTextContinue = 'Continue';
}

// Locate page
class LocateStrings {
  LocateStrings._();
  static const String title = 'Locate Inventory';
  static const String subtitle = 'Find your products in real time';
  static const String chooseProduct = 'Choose Product';
  static const String searchHint = 'Search';
  static const String pickExactProduct = 'Pick Exact Product';
  static const String searchRFIDHint = 'Search for RFID serial number';
}