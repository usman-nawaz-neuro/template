abstract interface class ConnectivityProbe {
  Future<bool> get isConnected;

  Stream<bool> get onStatusChange;

  void dispose();
}
