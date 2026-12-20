import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class FoodBridgeGeoPoint {
  const FoodBridgeGeoPoint({
    required this.latitude,
    required this.longitude,
  });

  final double latitude;
  final double longitude;
}

class FoodBridgeLocationGeocoder {
  static const secretName = 'openCageGeocodingApiKey';
  static const _requestTimeout = Duration(seconds: 10);
  static const _minimumConfidence = 7;

  static String requireApiKey(String? value) {
    final apiKey = value?.trim();
    if (apiKey == null || apiKey.isEmpty) {
      throw FoodBridgeProfileValidationException(
        message:
            "OpenCage is not configured. Add the Serverpod secret "
            "'$secretName' or enter manual latitude and longitude.",
      );
    }
    return apiKey;
  }

  static Uri buildRequestUri({
    required String apiKey,
    required String postalCode,
    required String city,
    required String state,
  }) {
    final query = [
      postalCode.trim(),
      city.trim(),
      state.trim(),
    ].where((part) => part.isNotEmpty).join(', ');
    if (query.length < 2) {
      throw FoodBridgeProfileValidationException(
        message: 'Enter a city, state, and postal code to find your area.',
      );
    }

    return Uri.https(
      'api.opencagedata.com',
      '/geocode/v1/json',
      {
        'key': apiKey,
        'q': query,
        'no_record': '1',
        'no_annotations': '1',
        'limit': '1',
      },
    );
  }

  static Future<FoodBridgeGeoPoint> geocodeArea(
    Session session, {
    required String postalCode,
    required String city,
    required String state,
  }) async {
    final apiKey = requireApiKey(session.passwords[secretName]);
    final uri = buildRequestUri(
      apiKey: apiKey,
      postalCode: postalCode,
      city: city,
      state: state,
    );
    final client = HttpClient();

    try {
      final request = await client.getUrl(uri).timeout(_requestTimeout);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      final response = await request.close().timeout(_requestTimeout);
      if (response.statusCode != HttpStatus.ok) {
        throw _providerError(
          'OpenCage returned HTTP ${response.statusCode}.',
        );
      }

      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(_requestTimeout);
      return parseResponse(
        body,
        postalCode: postalCode,
        city: city,
        state: state,
      );
    } on TimeoutException {
      throw _providerError(
        'OpenCage timed out. No location coordinates were saved.',
      );
    } on IOException {
      throw _providerError(
        'OpenCage could not be reached securely. No location coordinates were saved.',
      );
    } on FormatException {
      throw _providerError(
        'OpenCage returned an unreadable response. No location coordinates were saved.',
      );
    } finally {
      client.close(force: true);
    }
  }

  static FoodBridgeGeoPoint parseResponse(
    String body, {
    required String postalCode,
    required String city,
    required String state,
  }) {
    final decoded = jsonDecode(body);
    if (decoded is! Map<String, dynamic>) {
      throw _qualityError();
    }

    final status = decoded['status'];
    if (status is Map<String, dynamic> && status['code'] != 200) {
      final code = status['code'];
      final message = switch (code) {
        401 => 'OpenCage rejected its API key. Check the Serverpod secret.',
        402 => 'The OpenCage account has reached its request quota.',
        429 => 'OpenCage is rate-limiting requests. Try again shortly.',
        _ => 'OpenCage returned provider status $code.',
      };
      throw _providerError('$message No location coordinates were saved.');
    }

    final results = decoded['results'];
    if (results is! List || results.isEmpty) {
      throw FoodBridgeProfileValidationException(
        message:
            'OpenCage could not find this area. Check the city, state, and '
            'postal code or enter manual coordinates.',
      );
    }

    final result = results.first;
    if (result is! Map<String, dynamic>) throw _qualityError();

    final confidence = result['confidence'];
    if (confidence is! num || confidence < _minimumConfidence) {
      throw FoodBridgeProfileValidationException(
        message:
            'OpenCage returned a low-confidence location. No coordinates '
            'were saved; enter manual coordinates instead.',
      );
    }

    final components = result['components'];
    if (components is! Map<String, dynamic>) throw _qualityError();
    final returnedPostalCode = components['postcode'];
    final postalMatches =
        returnedPostalCode is String &&
        _normalize(returnedPostalCode) == _normalize(postalCode);
    final cityMatches = _componentMatches(
      components,
      const ['city', 'town', 'village', 'municipality'],
      city,
    );
    final stateMatches = _componentMatches(
      components,
      const ['state', 'state_code', 'province'],
      state,
    );

    if ((returnedPostalCode is String && !postalMatches) ||
        !components.containsKey('country_code') ||
        !cityMatches ||
        !stateMatches) {
      throw FoodBridgeProfileValidationException(
        message:
            'OpenCage returned a location that does not match the entered '
            'area. No coordinates were saved; enter manual coordinates '
            'instead.',
      );
    }

    final geometry = result['geometry'];
    if (geometry is! Map<String, dynamic>) throw _qualityError();
    final latitude = geometry['lat'];
    final longitude = geometry['lng'];
    if (latitude is! num || longitude is! num) throw _qualityError();
    validateCoordinates(latitude.toDouble(), longitude.toDouble());

    if (!postalMatches) {
      throw FoodBridgeProfileValidationException(
        message:
            'OpenCage could not verify the postal code for this result. '
            'No coordinates were saved; enter manual coordinates instead.',
      );
    }

    return FoodBridgeGeoPoint(
      latitude: latitude.toDouble(),
      longitude: longitude.toDouble(),
    );
  }

  static void validateCoordinates(double latitude, double longitude) {
    if (!latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw FoodBridgeProfileValidationException(
        message:
            'Coordinates must use valid latitude (-90 to 90) and longitude '
            '(-180 to 180) values.',
      );
    }
  }

  static double distanceInKilometres({
    required double fromLatitude,
    required double fromLongitude,
    required double toLatitude,
    required double toLongitude,
  }) {
    validateCoordinates(fromLatitude, fromLongitude);
    validateCoordinates(toLatitude, toLongitude);

    const earthRadiusKm = 6371.0088;
    final latitudeDelta = _radians(toLatitude - fromLatitude);
    final longitudeDelta = _radians(toLongitude - fromLongitude);
    final haversine =
        math.pow(math.sin(latitudeDelta / 2), 2) +
        math.cos(_radians(fromLatitude)) *
            math.cos(_radians(toLatitude)) *
            math.pow(math.sin(longitudeDelta / 2), 2);
    final boundedHaversine = haversine.clamp(0.0, 1.0);
    return earthRadiusKm *
        2 *
        math.atan2(
          math.sqrt(boundedHaversine),
          math.sqrt(1 - boundedHaversine),
        );
  }

  static bool _componentMatches(
    Map<String, dynamic> components,
    List<String> keys,
    String expected,
  ) {
    final normalizedExpected = _normalize(expected);
    return keys.any((key) {
      final value = components[key];
      return value is String && _normalize(value) == normalizedExpected;
    });
  }

  static String _normalize(String value) =>
      value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

  static double _radians(double degrees) => degrees * math.pi / 180;

  static FoodBridgeProfileValidationException _qualityError() =>
      FoodBridgeProfileValidationException(
        message:
            'OpenCage returned an invalid location result. No coordinates '
            'were saved; enter manual coordinates instead.',
      );

  static FoodBridgeProfileValidationException _providerError(String message) =>
      FoodBridgeProfileValidationException(message: message);
}
