import 'package:ecommerse_app/features/terms%20of%20service/model/terms.dart';

class TermsRepository {
  List<Terms> getTerms() {
    return [
      Terms(
        title: 'Welcome to Fashion Store',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
      Terms(
        title: 'Account Resgistration',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
      Terms(
        title: 'User Responsibilities',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
      Terms(
        title: 'Privacy Policy',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
      Terms(
        title: 'Intellectual Property',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
      Terms(
        title: 'Termination',
        content:
            'By accessing and using this application, you accept and agree to be bound by the terms and provision of this agreement.',
      ),
    ];
  }
}
