
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

Future<Uint8List?> captureScreenshotToMemory() async {
  const script = '''
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.SendKeys]::SendWait('{PRTSC}')
Start-Sleep -Milliseconds 500

if ([System.Windows.Forms.Clipboard]::ContainsImage()) {
    \$img = [System.Windows.Forms.Clipboard]::GetImage()
    
    \$ms = New-Object System.IO.MemoryStream
    \$img.Save(\$ms, [System.Drawing.Imaging.ImageFormat]::Png)
    \$ms.Position = 0

    \$bytes = \$ms.ToArray()
    \$base64 = [System.Convert]::ToBase64String(\$bytes)
    Write-Output "SCREENSHOT_BASE64:\$base64"
} else {
    Write-Output "ERROR:No image in clipboard"
    exit 1
}
''';

  try {
    final result = await Process.run(
      'powershell',
      ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-Command', script],
    );

    final output = result.stdout.toString();

    if (output.contains('SCREENSHOT_BASE64:')) {
      final base64String = output.split('SCREENSHOT_BASE64:')[1].trim();
      final bytes = base64Decode(base64String);
      return bytes;
    } else {
      print('❌ Error capturing screenshot: ${result.stderr.isNotEmpty ? result.stderr : output}');
      return null;
    }
  } catch (e) {
    print('❌ Exception: $e');
    return null;
  }
}
