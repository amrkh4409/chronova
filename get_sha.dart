
import 'dart:io';

void main() async {
  final process = await Process.run(
    'keytool', 
    [
      '-list', 
      '-v', 
      '-keystore', 'android/app/upload-keystore.jks', 
      '-alias', 'amrkha1ed', 
      '-storepass', 'Chronova#4409rm'
    ],
    runInShell: true,
  );
  
  final output = process.stdout.toString();
  final lines = output.split('\n');
  
  print('--- RELEASE KEY FINGERPRINTS ---');
  for (var line in lines) {
    if (line.trim().startsWith('SHA1:') || line.trim().startsWith('SHA256:')) {
      final label = line.trim().split(':')[0];
      final value = line.trim().substring(label.length + 1).trim();
      print('$label:');
      // Print in chunks of 47 chars (approx half line)
      for (var i = 0; i < value.length; i += 45) {
        var end = (i + 45 < value.length) ? i + 45 : value.length;
        print('  ${value.substring(i, end)}');
      }
      print(''); // Empty line for spacing
    }
  }
  print('--------------------------------');
}
