import 'package:win32/win32.dart';
import 'package:ffi/ffi.dart';

String getActiveWindowTitle() {
  final hwnd = GetForegroundWindow(); // Get handle of active window
  final buffer = wsalloc(256);        // Allocate memory for title
  GetWindowText(hwnd, buffer, 256);   // Fill buffer with window title
  final title = buffer.toDartString(); // Convert to Dart string
  free(buffer);                       // Free memory
  return title;
}
