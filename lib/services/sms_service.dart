import 'package:telephony/telephony.dart';

class SmsService {
  final Telephony _telephony = Telephony.instance;

  Future<void> sendSms({required String phoneNumber, required String message}) async {
    await _telephony.sendSms(to: phoneNumber, message: message);
  }
}
