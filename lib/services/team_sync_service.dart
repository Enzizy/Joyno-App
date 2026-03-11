import 'package:http/http.dart' as http;

import '../data/team_members.dart';

class TeamSyncService {
  static const String _teamUrl = 'https://joynomedia.com/team/';

  Future<List<TeamMember>> fetchRemoteMembers() async {
    final response = await http
        .get(Uri.parse(_teamUrl))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Team page request failed (${response.statusCode}).');
    }

    final parsed = _parseProfiles(response.body);
    if (parsed.isEmpty) {
      throw Exception('No team profiles found in page source.');
    }
    return parsed;
  }

  List<TeamMember> _parseProfiles(String html) {
    const marker = 'const profiles = {';
    final markerIndex = html.indexOf(marker);
    if (markerIndex < 0) return const [];

    final blockStart = html.indexOf('{', markerIndex);
    if (blockStart < 0) return const [];

    final blockEnd = _findMatchingBrace(html, blockStart);
    if (blockEnd < 0) return const [];

    final profilesBlock = html.substring(blockStart + 1, blockEnd);
    final entryRegex = RegExp(
      r'([A-Za-z0-9_]+)\s*:\s*\{([\s\S]*?)\}\s*,?',
      multiLine: true,
    );

    final members = <TeamMember>[];
    final seen = <String>{};

    for (final match in entryRegex.allMatches(profilesBlock)) {
      final body = match.group(2) ?? '';

      final name = _extractField(body, 'name');
      final role = _extractField(body, 'role');
      final imageUrl = _extractField(body, 'img');

      if (name.isEmpty || role.isEmpty || imageUrl.isEmpty) continue;
      if (!seen.add(name.toLowerCase())) continue;

      members.add(
        TeamMember(
          tag: _extractField(body, 'tag'),
          name: name,
          role: role,
          imageUrl: imageUrl,
          email: _extractField(body, 'email'),
          bio: _extractField(body, 'bio'),
        ),
      );
    }

    return members;
  }

  int _findMatchingBrace(String input, int openBraceIndex) {
    var depth = 0;
    for (var i = openBraceIndex; i < input.length; i++) {
      final ch = input[i];
      if (ch == '{') depth++;
      if (ch == '}') {
        depth--;
        if (depth == 0) return i;
      }
    }
    return -1;
  }

  String _extractField(String source, String field) {
    final regex = RegExp('$field\\s*:\\s*"([\\s\\S]*?)"', multiLine: true);
    final match = regex.firstMatch(source);
    if (match == null) return '';
    return match.group(1)?.trim() ?? '';
  }
}
