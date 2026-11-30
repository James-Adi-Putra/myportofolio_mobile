import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/models/project.dart';
import 'package:myportofolio_mobile/services/api_client.dart';

void main() {
  // Helpers 
  Map<String, dynamic> _fakeExperience({String id = 'exp-001'}) => {
        'id': id,
        'title': 'Ketua Yearbook SMA',
        'category': 'organization',
        'category_display': 'Organization',
        'description': 'Test deskripsi pengalaman.',
        'thumbnail':
            'https://raw.githubusercontent.com/James-Adi-Putra/myportofolio/master/static/img/yearbook.svg',
        'ended_at': '2026-09-08T00:00:00Z',
        'is_ongoing': false,
        'star_count': 1,
        'is_starred': false,
        'starred_by_names': 'james',
      };

  Map<String, dynamic> _fakeProject({String id = 'proj-001'}) => {
        'id': id,
        'title': 'My Portfolio Web',
        'description': 'Proyek portofolio Django.',
        'skills_used': 'Django, Python',
        'project_url': 'https://github.com/James-Adi-Putra/myportofolio',
        'project_image_url': '',
      };

  //  getExperiences 
  group('ApiClient.getExperiences()', () {
    test('returns list of Experience on 200', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode([_fakeExperience(), _fakeExperience(id: 'exp-002')]),
            200,
          ),
        ),
        baseUrl: 'http://localhost',
      );

      final result = await client.getExperiences();

      expect(result, isA<List<Experience>>());
      expect(result.length, 2);
      expect(result.first.title, 'Ketua Yearbook SMA');
      expect(result.first.category, 'organization');
      expect(result.first.categoryDisplay, 'Organization');
      expect(result.first.starCount, 1);
    });

    test('throws ApiException(401) on unauthorized', () async {
      final client = ApiClient(
        client: MockClient((_) async => http.Response('Unauthorized', 401)),
        baseUrl: 'http://localhost',
      );

      expect(
        client.getExperiences,
        throwsA(
          isA<ApiException>().having(
            (e) => e.statusCode,
            'statusCode',
            401,
          ),
        ),
      );
    });

    test('throws ApiException(500) on server error', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response('Internal Server Error', 500),
        ),
        baseUrl: 'http://localhost',
      );

      expect(client.getExperiences, throwsA(isA<ApiException>()));
    });
  });

  // createExperience 
  group('ApiClient.createExperience()', () {
    test('returns created Experience on 201', () async {
      final newExp = Experience(
        title: 'Staff PSDM',
        category: 'organization',
        description: 'Deskripsi test.',
        thumbnail: '',
      );

      final client = ApiClient(
        client: MockClient(
          (request) async {
            // Pastikan Authorization header dikirim
            expect(
              request.headers['Authorization'],
              'Token my-test-token',
            );
            return http.Response(
              jsonEncode(_fakeExperience()),
              201,
            );
          },
        ),
        baseUrl: 'http://localhost',
      );

      final result = await client.createExperience(
        newExp,
        token: 'my-test-token',
      );

      expect(result, isA<Experience>());
      expect(result.title, 'Ketua Yearbook SMA');
    });

    test('throws ApiException(400) on bad request', () async {
      final newExp = Experience(
        title: '',
        category: 'organization',
        description: '',
        thumbnail: '',
      );

      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response('{"title": ["This field is required."]}', 400),
        ),
        baseUrl: 'http://localhost',
      );

      expect(
        () => client.createExperience(newExp, token: 'token'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 400),
        ),
      );
    });
  });

  // getProjects 
  group('ApiClient.getProjects()', () {
    test('returns list of Project on 200', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode([_fakeProject()]),
            200,
          ),
        ),
        baseUrl: 'http://localhost',
      );

      final result = await client.getProjects();

      expect(result, isA<List<Project>>());
      expect(result.length, 1);
      expect(result.first.title, 'My Portfolio Web');
      expect(result.first.skillsUsed, 'Django, Python');
    });
  });

  // obtainToken 
  group('ApiClient.obtainToken()', () {
    test('returns token string on 200', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response(
            jsonEncode({'token': 'secret-token-123'}),
            200,
          ),
        ),
        baseUrl: 'http://localhost',
      );

      final token = await client.obtainToken('james', 'password');
      expect(token, 'secret-token-123');
    });

    test('throws ApiException(400) on wrong credentials', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async =>
              http.Response('{"non_field_errors": ["Unable to log in"]}', 400),
        ),
        baseUrl: 'http://localhost',
      );

      expect(
        () => client.obtainToken('wrong', 'wrong'),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 400),
        ),
      );
    });
  });

  // logout
  group('ApiClient.logout()', () {
    test('completes without error on 200', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response('', 200),
        ),
        baseUrl: 'http://localhost',
      );

      expect(
        () => client.logout(token: 'my-token'),
        returnsNormally,
      );
    });

    test('throws ApiException(401) if token invalid', () async {
      final client = ApiClient(
        client: MockClient(
          (_) async => http.Response('Unauthorized', 401),
        ),
        baseUrl: 'http://localhost',
      );

      expect(
        () => client.logout(token: 'invalid-token'),
        throwsA(isA<ApiException>()),
      );
    });
  });
}