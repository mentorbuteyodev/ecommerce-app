import 'package:ecommerse_app/features/privacy%20policy/model/policy.dart';

class PolicyRepository {
  List<Policy> getPolicy() {
    return [
      Policy(
        title: 'Information We Collect',
        content:
            'We collect information that you provide directly to us, including name, email address, and shipping information.',
      ),
      Policy(
        title: 'How We Use Your Information',
        content:
            'We use the information we collect to provide, maintain, and improve our services, process your transcations, and send you updates.',
      ),
      Policy(
        title: 'Information Sharing',
        content:
            'We collect information that you provide directly to us, including name, email address, and shipping information.',
      ),
      Policy(
        title: 'Data Security',
        content:
            'We collect information that you provide directly to us, including name, email address, and shipping information.',
      ),
      Policy(
        title: 'Your Rights',
        content:
            'We collect information that you provide directly to us, including name, email address, and shipping information.',
      ),
      Policy(
        title: 'Cookie Policy',
        content:
            'We collect information that you provide directly to us, including name, email address, and shipping information.',
      ),
    ];
  }
}
