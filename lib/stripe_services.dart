import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;
import 'package:roamly/constants.dart';

class StripeService {


  void makePayment(int amount, String currency,BuildContext context) async {
    try {
      var paymentIntent = await createPaymentIntent(amount, currency);

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent['client_secret'],
          merchantDisplayName: 'Roamly'
        ),
      );

      await Stripe.instance.presentPaymentSheet(
          options: PaymentSheetPresentOptions(
            timeout: 10,
          )
      );

      print('Payment Intent Created: ${paymentIntent['id']}');
    } catch (e) {
      print('Payment failed: $e');
    }
  }


  static Future<Map<String, dynamic>> createPaymentIntent(
      int amount, String currency) async {
    try {
      final url = Uri.parse('https://api.stripe.com/v1/payment_intents');
      final response = await http.post(
        url,
        headers: {
          'Authorization': 'Bearer ${dotenv.env["STRIPE_SECRET_KEY"]}',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'amount': amount.toString(),
          'currency': currency,
          'payment_method_types[]': 'card',
        },
      );

      if (response.statusCode == 200) {

        print(response.body);

        return jsonDecode(response.body);


      } else {
        throw Exception('Failed to create Payment Intent: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error creating Payment Intent: $e');
    }
  }
}