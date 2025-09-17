class LinkUtils {
  static String googleMapsFromCoords(double latitude, double longitude) {
    return 'https://maps.google.com/?q=$latitude,$longitude';
  }
}

class FormatUtils {
  static String twoDigits(int n) => n.toString().padLeft(2, '0');
}

