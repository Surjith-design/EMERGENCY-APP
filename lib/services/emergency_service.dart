import 'package:url_launcher/url_launcher.dart';

/// Emergency Service
/// Handles making calls and sending SMS for emergency situations
class EmergencyService {
  
  /// Make a phone call to the specified number
  /// [phoneNumber]: Phone number to call (format: +1-555-0100 or 1115550100)
  /// Returns: true if call was initiated, false otherwise
  static Future<bool> makeCall(String phoneNumber) async {
    try {
      // Format phone number by removing special characters
      final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
      
      // Create tel URI
      final Uri telLink = Uri(scheme: 'tel', path: cleanNumber);
      
      // Check if the device can launch the tel scheme
      if (await canLaunchUrl(telLink)) {
        await launchUrl(telLink);
        return true;
      } else {
        throw Exception('Could not launch phone call');
      }
    } catch (e) {
      throw Exception('Error making call: $e');
    }
  }

  /// Send SMS with location information
  /// [phoneNumber]: Phone number to send SMS to
  /// [message]: Message content
  /// Returns: true if SMS was initiated, false otherwise
  static Future<bool> sendSMS(String phoneNumber, String message) async {
    try {
      // Format phone number
      final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
      
      // Create SMS URI with pre-filled message
      final Uri smsLink = Uri(
        scheme: 'sms',
        path: cleanNumber,
        queryParameters: {'body': message},
      );
      
      // Check if device can send SMS
      if (await canLaunchUrl(smsLink)) {
        await launchUrl(smsLink);
        return true;
      } else {
        throw Exception('Could not launch SMS');
      }
    } catch (e) {
      throw Exception('Error sending SMS: $e');
    }
  }

  /// Call emergency number (911 in US, 999 in UK, 112 in EU, etc.)
  /// [emergencyNumber]: The emergency number to call (default: 911)
  /// Returns: true if call was initiated
  static Future<bool> callEmergency({String emergencyNumber = '911'}) async {
    return makeCall(emergencyNumber);
  }

  /// Check if phone call is supported on this device
  static Future<bool> canMakePhoneCall() async {
    final Uri telLink = Uri(scheme: 'tel', path: '');
    return canLaunchUrl(telLink);
  }

  /// Check if SMS is supported on this device
  static Future<bool> canSendSMS() async {
    final Uri smsLink = Uri(scheme: 'sms', path: '');
    return canLaunchUrl(smsLink);
  }
}
