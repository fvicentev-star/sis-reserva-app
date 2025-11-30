class QRStorage {
  static List<Map<String, dynamic>> misQR = [];

  static void guardarQR(Map<String, dynamic> qrData) {
    misQR.add(qrData);
  }
}