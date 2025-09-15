import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

Future<Uint8List?> captureScreenshotToMemory() async {
  const script = r'''
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$screenBounds = [System.Windows.Forms.Screen]::PrimaryScreen.Bounds
$bitmap = New-Object System.Drawing.Bitmap $screenBounds.Width, $screenBounds.Height
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.CopyFromScreen($screenBounds.Location, [System.Drawing.Point]::Empty, $screenBounds.Size)

$ms = New-Object System.IO.MemoryStream
$bitmap.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
$bitmap.Dispose()
$graphics.Dispose()
$ms.Position = 0

$bytes = $ms.ToArray()
$base64 = [System.Convert]::ToBase64String($bytes)
Write-Output "SCREENSHOT_BASE64:$base64"
''';

  try {
    final result = await Process.run(
      'powershell',
      ['-NoProfile', '-ExecutionPolicy', 'Bypass', '-Command', script],
    );

    final output = result.stdout.toString();

    if (output.contains('SCREENSHOT_BASE64:')) {
      final base64String = output.split('SCREENSHOT_BASE64:')[1].trim();
      return base64Decode(base64String);
    } else {
      print('❌ Error: ${result.stderr.isNotEmpty ? result.stderr : output}');
      return null;
    }
  } catch (e) {
    print('❌ Exception: $e');
    return null;
  }
}
