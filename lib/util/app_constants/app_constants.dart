class AppConstants {
  // Shared Key
  static const String token = 'token';

  //--------------notices (mock api)---------------
  static const String mockBaseUrl = 'https://mock.notice101.invalid';
  static const String notices = '/notices';
  static String markNoticeRead({required String id}) => '/notices/$id/read';
  static const String markAllNoticesRead = '/notices/read-all';
}
