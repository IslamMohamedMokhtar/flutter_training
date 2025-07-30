import 'package:share_plus/share_plus.dart';

class ShareExtensionUtil{
  void share(String url, String subject){
    Share.share(url, subject: subject);
  }
}