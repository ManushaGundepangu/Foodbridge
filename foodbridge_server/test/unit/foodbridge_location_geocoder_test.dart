import 'package:foodbridge_server/src/foodbridge/foodbridge_location_geocoder.dart';
import 'package:foodbridge_server/src/generated/protocol.dart';
import 'package:test/test.dart';

void main() {
  group('OpenCage location geocoder', () {
    test('builds a private HTTPS request from area fields only', () {
      final uri = FoodBridgeLocationGeocoder.buildRequestUri(
        apiKey: 'test-key',
        postalCode: '90210',
        city: 'Springfield',
        state: 'CA',
      );

      expect(uri.scheme, 'https');
      expect(uri.host, 'api.opencagedata.com');
      expect(uri.queryParameters['no_record'], '1');
      expect(uri.queryParameters['limit'], '1');
      expect(uri.queryParameters['q'], '90210, Springfield, CA');
      expect(uri.queryParameters, isNot(contains('address')));
      expect(uri.queryParameters, isNot(contains('name')));
      expect(uri.queryParameters, isNot(contains('email')));
      expect(uri.queryParameters, isNot(contains('phone')));
    });

    test('accepts a verified area result with valid coordinates', () {
      final point = FoodBridgeLocationGeocoder.parseResponse(
        _response(
          confidence: 8,
          latitude: 37.73,
          longitude: -122.42,
          postalCode: '90210',
        ),
        postalCode: '90210',
        city: 'Springfield',
        state: 'CA',
      );

      expect(point.latitude, 37.73);
      expect(point.longitude, -122.42);
    });

    test('rejects low-confidence, mismatched and out-of-range results', () {
      expect(
        () => FoodBridgeLocationGeocoder.parseResponse(
          _response(
            confidence: 6,
            latitude: 37.73,
            longitude: -122.42,
            postalCode: '90210',
          ),
          postalCode: '90210',
          city: 'Springfield',
          state: 'CA',
        ),
        throwsA(isA<FoodBridgeProfileValidationException>()),
      );
      expect(
        () => FoodBridgeLocationGeocoder.parseResponse(
          _response(
            confidence: 9,
            latitude: 37.73,
            longitude: -122.42,
            postalCode: '99999',
          ),
          postalCode: '90210',
          city: 'Springfield',
          state: 'CA',
        ),
        throwsA(isA<FoodBridgeProfileValidationException>()),
      );
      expect(
        () => FoodBridgeLocationGeocoder.parseResponse(
          _response(
            confidence: 9,
            latitude: 91,
            longitude: -122.42,
            postalCode: '90210',
          ),
          postalCode: '90210',
          city: 'Springfield',
          state: 'CA',
        ),
        throwsA(isA<FoodBridgeProfileValidationException>()),
      );
    });

    test('reports the Serverpod secret name when no API key is configured', () {
      expect(
        () => FoodBridgeLocationGeocoder.requireApiKey(null),
        throwsA(
          isA<FoodBridgeProfileValidationException>().having(
            (error) => error.message,
            'message',
            contains(FoodBridgeLocationGeocoder.secretName),
          ),
        ),
      );
    });

    test('calculates distance in kilometres on the server', () {
      final distance = FoodBridgeLocationGeocoder.distanceInKilometres(
        fromLatitude: 0,
        fromLongitude: 0,
        toLatitude: 0,
        toLongitude: 1,
      );

      expect(distance, closeTo(111.195, 0.01));
    });
  });
}

String _response({
  required num confidence,
  required num latitude,
  required num longitude,
  required String postalCode,
}) =>
    '''
{
  "status": {"code": 200, "message": "OK"},
  "results": [{
    "confidence": $confidence,
    "components": {
      "country_code": "us",
      "postcode": "$postalCode",
      "city": "Springfield",
      "state": "CA"
    },
    "geometry": {"lat": $latitude, "lng": $longitude}
  }]
}
''';
