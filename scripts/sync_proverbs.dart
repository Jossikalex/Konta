import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart';

// --- CONFIGURATION ---
const String sdkPath = 'assets/data/Proverb-SDK.json';
const String dataPath = 'assets/data/Proverbs.json';
const String collectionName = 'proverbs';
const List<String> scopes = ['https://www.googleapis.com/auth/datastore'];

void main() async {
  print('🚀 Initializing Cloud Sync...');

  try {
    // 1. Load Credentials
    final sdkFile = File(sdkPath);
    if (!await sdkFile.exists()) throw 'SDK file not found at $sdkPath';
    final sdkJson = jsonDecode(await sdkFile.readAsString());
    final credentials = ServiceAccountCredentials.fromJson(sdkJson);
    final projectId = sdkJson['project_id'];

    // 2. Authenticate
    final client = await clientViaServiceAccount(credentials, scopes);
    print('✅ Authenticated as ${sdkJson['client_email']}');

    // 3. Load Data
    final dataFile = File(dataPath);
    if (!await dataFile.exists()) throw 'Data file not found at $dataPath';
    final data = jsonDecode(await dataFile.readAsString());
    final proverbs = data['__collections__']?['proverbs'] as Map<String, dynamic>?;

    if (proverbs == null) throw 'Invalid data structure in $dataPath';

    final proverbList = proverbs.values.toList();
    final total = proverbList.length;
    print('📦 Found $total proverbs to sync.\n');

    // 4. Sync each proverb
    int successCount = 0;
    int failCount = 0;

    for (int i = 0; i < total; i++) {
      final p = proverbList[i] as Map<String, dynamic>;
      final docId = p['id'].toString();

      // Convert to Firestore REST format
      final payload = {
        "fields": {
          "id": {"integerValue": p['id'].toString()},
          "letter": {"stringValue": p['letter'] ?? ""},
          "konta": {"stringValue": p['konta'] ?? ""},
          "kontaScript": {"stringValue": p['kontaScript'] ?? ""},
          "amharic": {"stringValue": p['amharic'] ?? ""},
          "english": {"stringValue": p['english'] ?? ""},
          "meaning": {"stringValue": p['meaning'] ?? ""},
          "category": {"stringValue": p['category'] ?? ""},
          "audioUrl": {"stringValue": p['audioUrl'] ?? ""},
          "isFeatured": {"booleanValue": p['isFeatured'] ?? false},
          "tags": {
            "arrayValue": {
              "values": (p['tags'] as List? ?? []).map((t) => {"stringValue": t.toString()}).toList()
            }
          }
        }
      };

      final url = 'https://firestore.googleapis.com/v1/projects/$projectId/databases/(default)/documents/$collectionName/$docId';
      
      final response = await client.patch(
        Uri.parse(url),
        body: jsonEncode(payload),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        successCount++;
      } else {
        failCount++;
        print('\n❌ Failed to sync $docId: ${response.body}');
      }

      // Progress bar
      final progress = ((i + 1) / total * 100).toStringAsFixed(1);
      stdout.write('\r🔄 Progress: $progress% ($successCount/$total)');
    }

    print('\n\n✨ Sync Completed!');
    print('✅ Success: $successCount');
    if (failCount > 0) print('❌ Failed: $failCount');

    client.close();
  } catch (e) {
    print('\n🔥 FATAL ERROR: $e');
  }
}
