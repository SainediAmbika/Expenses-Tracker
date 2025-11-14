import 'dart:io';

Future<String?> getLocalIpAddress() async {
  try {
    for (var interface in await NetworkInterface.list(
      type: InternetAddressType.IPv4,
    )) {
      for (var addr in interface.addresses) {
        // Skip loopback (e.g., 127.0.0.1)
        if (!addr.isLoopback) {
          var IPV4 = addr.address;
          print("IPV4 : $IPV4");
          return addr.address; // e.g. "192.168.1.10"
        }
      }
    }
  } catch (e) {
    print("Error getting local IP: $e");
  }
  return null;
}

final url =
    'http://172.16.16.69:3001'; // Local IP(Dynamic IP Address) / Static IP Address and Backend Port Number
final signup = "$url/signup";
