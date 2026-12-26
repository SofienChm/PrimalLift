/// Account-wide actions of the You tab. They touch every feature's data, so
/// the app layer implements them (`lib/app/account/`).
abstract interface class AccountActions {
  /// Deletes the account: cloud data and sign-in on the server, then every
  /// piece of data on this device. An account user must give their
  /// [password] again; a guest passes null. Throws `AuthFailure`.
  Future<void> deleteAccount({String? password});

  /// Writes all the user's data to a JSON file and opens the share sheet.
  Future<void> exportData();
}
