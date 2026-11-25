import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:calo_ai/services/api_client.dart';
import 'package:calo_ai/services/api_exception.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _MemoryTokenStore implements TokenStore {
  _MemoryTokenStore([Map<String, String>? initial])
      : _values = Map<String, String>.from(initial ?? {});

  final Map<String, String> _values;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

void main() {
  group('ApiClient single-flight refresh & error handling', () {
    test('ApiClient() factory returns a singleton instance', () {
      expect(identical(ApiClient(), ApiClient()), isTrue);
    });

    test('concurrent 401 responses share a single refresh call and succeed',
        () async {
      final tokens = _MemoryTokenStore({
        'caloai_access_token': 'expired-access',
        'caloai_refresh_token': 'valid-refresh',
      });
      var refreshCalls = 0;
      var sessionExpiredCalls = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v1/auth/refresh') {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return http.Response(
            jsonEncode({
              'access_token': 'new-access',
              'refresh_token': 'new-refresh',
            }),
            200,
          );
        }
        if (request.headers['Authorization'] == 'Bearer new-access') {
          return http.Response(
            jsonEncode({'ok': true, 'path': request.url.path}),
            200,
          );
        }
        return http.Response('Unauthorized', 401);
      });

      final client = ApiClient.forTesting(
        client: mockHttp,
        tokenStore: tokens,
        onSessionExpired: () => sessionExpiredCalls++,
      );

      final results = await Future.wait([
        client.getUsage(),
        client.getRewards(),
        client.getSubscription(),
      ]);

      expect(refreshCalls, 1);
      expect(sessionExpiredCalls, 0);
      expect(results.every((r) => r['ok'] == true), isTrue);
      expect(await tokens.read('caloai_access_token'), 'new-access');
      expect(await tokens.read('caloai_refresh_token'), 'new-refresh');
    });

    test(
        'when refresh fails, all waiting requests receive unauthorized ApiException and sign-out fires once',
        () async {
      final tokens = _MemoryTokenStore({
        'caloai_access_token': 'expired-access',
        'caloai_refresh_token': 'revoked-refresh',
      });
      var refreshCalls = 0;
      var sessionExpiredCalls = 0;

      final mockHttp = MockClient((request) async {
        if (request.url.path == '/api/v1/auth/refresh') {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return http.Response(
            jsonEncode({'detail': 'Refresh token revoked'}),
            401,
          );
        }
        return http.Response('Unauthorized', 401);
      });

      final client = ApiClient.forTesting(
        client: mockHttp,
        tokenStore: tokens,
        onSessionExpired: () => sessionExpiredCalls++,
      );

      final outcomes = await Future.wait([
        client.getUsage().then<Object>((v) => v).catchError((Object e) => e),
        client.getRewards().then<Object>((v) => v).catchError((Object e) => e),
        client
            .getSubscription()
            .then<Object>((v) => v)
            .catchError((Object e) => e),
      ]);

      expect(refreshCalls, 1);
      expect(sessionExpiredCalls, 1);
      expect(await tokens.read('caloai_access_token'), isNull);
      expect(await tokens.read('caloai_refresh_token'), isNull);
      for (final outcome in outcomes) {
        expect(outcome, isA<ApiException>());
        final err = outcome as ApiException;
        expect(err.code, 'unauthorized');
        expect(err.userMessage, isNot(contains('10.0.2.2')));
      }
    });

    test('SocketException and TimeoutException never expose internal host info',
        () async {
      final tokens = _MemoryTokenStore();
      final socketClient = ApiClient.forTesting(
        client: MockClient(
          (_) async => throw const SocketException('Connection refused'),
        ),
        tokenStore: tokens,
        baseUrl: 'http://10.0.2.2:8000',
      );

      await expectLater(
        () => socketClient.getUsage(),
        throwsA(
          isA<ApiException>()
              .having((e) => e.code, 'code', 'network')
              .having((e) => e.userMessage, 'userMessage',
                  isNot(contains('10.0.2.2')))
              .having((e) => e.userMessage, 'userMessage',
                  isNot(contains('adb reverse'))),
        ),
      );

      final timeoutClient = ApiClient.forTesting(
        client: MockClient(
          (_) async => throw TimeoutException('timed out'),
        ),
        tokenStore: tokens,
        baseUrl: 'http://10.0.2.2:8000',
      );

      await expectLater(
        () => timeoutClient.getUsage(),
        throwsA(
          isA<ApiException>()
              .having((e) => e.code, 'code', 'timeout')
              .having((e) => e.userMessage, 'userMessage',
                  isNot(contains('Render Free')))
              .having((e) => e.userMessage, 'userMessage',
                  isNot(contains('10.0.2.2'))),
        ),
      );
    });
  });
}
