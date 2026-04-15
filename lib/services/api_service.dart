import 'dart:convert';
import 'package:http/http.dart' as http;

/// API Service — connect this to your FastAPI / Flask backend
/// Replace BASE_URL with your deployed backend URL
class ApiService {
  static const String baseUrl = 'https://your-backend-api.com/api/v1';
  static String? _authToken;

  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  static void setAuthToken(String token) => _authToken = token;

  // ─── Auth ────────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    return _handleResponse(res);
  }

  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: _headers,
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return _handleResponse(res);
  }

  // ─── Resume ──────────────────────────────────────────────────────────

  /// Upload resume PDF/DOCX and get AI analysis
  static Future<Map<String, dynamic>> analyzeResume(List<int> fileBytes, String fileName) async {
    final request = http.MultipartRequest('POST', Uri.parse('$baseUrl/resume/analyze'));
    request.headers.addAll(_headers..remove('Content-Type'));
    request.files.add(http.MultipartFile.fromBytes('resume', fileBytes, filename: fileName));
    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);
    return _handleResponse(response);
  }

  /// Get extracted skills from resume
  static Future<Map<String, dynamic>> getResumeSkills() async {
    final res = await http.get(Uri.parse('$baseUrl/resume/skills'), headers: _headers);
    return _handleResponse(res);
  }

  /// Get ATS score and suggestions
  static Future<Map<String, dynamic>> getResumeScore() async {
    final res = await http.get(Uri.parse('$baseUrl/resume/score'), headers: _headers);
    return _handleResponse(res);
  }

  // ─── Skills & Gap Analysis ───────────────────────────────────────────

  static Future<Map<String, dynamic>> getSkillGap({required String targetRole}) async {
    final res = await http.get(
      Uri.parse('$baseUrl/skills/gap?role=${Uri.encodeComponent(targetRole)}'),
      headers: _headers,
    );
    return _handleResponse(res);
  }

  static Future<List<Map<String, dynamic>>> getCareerPaths() async {
    final res = await http.get(Uri.parse('$baseUrl/careers/paths'), headers: _headers);
    final data = _handleResponse(res);
    return List<Map<String, dynamic>>.from(data['paths'] ?? []);
  }

  // ─── Roadmap ─────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> getRoadmap({required String targetRole}) async {
    final res = await http.get(
      Uri.parse('$baseUrl/roadmap?role=${Uri.encodeComponent(targetRole)}'),
      headers: _headers,
    );
    return _handleResponse(res);
  }

  static Future<void> updateRoadmapStep({
    required String stepId,
    required String status, // 'completed' | 'inProgress' | 'locked'
  }) async {
    await http.patch(
      Uri.parse('$baseUrl/roadmap/steps/$stepId'),
      headers: _headers,
      body: jsonEncode({'status': status}),
    );
  }

  // ─── GitHub ──────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>> analyzeGitHub({required String username}) async {
    final res = await http.post(
      Uri.parse('$baseUrl/github/analyze'),
      headers: _headers,
      body: jsonEncode({'username': username}),
    );
    return _handleResponse(res);
  }

  // ─── Readiness Score ─────────────────────────────────────────────────

  static Future<Map<String, dynamic>> getReadinessScore() async {
    final res = await http.get(Uri.parse('$baseUrl/score'), headers: _headers);
    return _handleResponse(res);
  }

  // ─── Projects ────────────────────────────────────────────────────────

  static Future<List<Map<String, dynamic>>> getRecommendedProjects() async {
    final res = await http.get(Uri.parse('$baseUrl/projects/recommended'), headers: _headers);
    final data = _handleResponse(res);
    return List<Map<String, dynamic>>.from(data['projects'] ?? []);
  }

  // ─── Interview ───────────────────────────────────────────────────────

  static Future<List<Map<String, dynamic>>> getInterviewQuestions({
    String? type,
    String? difficulty,
  }) async {
    var url = '$baseUrl/interview/questions';
    final params = <String, String>{};
    if (type != null) params['type'] = type;
    if (difficulty != null) params['difficulty'] = difficulty;
    if (params.isNotEmpty) {
      url += '?' + params.entries.map((e) => '${e.key}=${e.value}').join('&');
    }
    final res = await http.get(Uri.parse(url), headers: _headers);
    final data = _handleResponse(res);
    return List<Map<String, dynamic>>.from(data['questions'] ?? []);
  }

  /// Send an answer to AI for evaluation
  static Future<Map<String, dynamic>> evaluateAnswer({
    required String questionId,
    required String answer,
  }) async {
    final res = await http.post(
      Uri.parse('$baseUrl/interview/evaluate'),
      headers: _headers,
      body: jsonEncode({'questionId': questionId, 'answer': answer}),
    );
    return _handleResponse(res);
  }

  // ─── Utils ───────────────────────────────────────────────────────────

  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }
    throw ApiException(
      statusCode: response.statusCode,
      message: _parseError(response.body),
    );
  }

  static String _parseError(String body) {
    try {
      final json = jsonDecode(body) as Map<String, dynamic>;
      return json['message'] ?? json['error'] ?? 'Unknown error';
    } catch (_) {
      return 'Server error';
    }
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String message;
  ApiException({required this.statusCode, required this.message});

  @override
  String toString() => 'ApiException($statusCode): $message';
}
