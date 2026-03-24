class AppAssets {
  AppAssets._();

  // Unsplash URLs used in the app
  static const String brandsImage =
      'https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=800';
  static const String looksImage =
      'https://images.unsplash.com/photo-1469334031218-e382a71b716b?w=800';

  // Placeholder avatar generator
  static String brandAvatar(String name) =>
      'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&background=16163A&color=C9A84C&size=128';
}
