@echo off
REM Run Flutter web on fixed hostname and port
flutter run -d chrome --web-hostname=localhost --web-port=8080 %*
