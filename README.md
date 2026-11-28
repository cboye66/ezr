# EasyRiz

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Run on simulator
 - flutter run

## Run on Web
 - flutter run -d chrome

## https://www.privacypolicygenerator.info

## Prepare of Playstore
https://docs.flutter.dev/deployment/android

https://www.youtube.com/watch?v=itY1VXp9pkc 

Deep Links
https://medium.com/@muhammad.fathy/deep-linking-in-flutter-a-comprehensive-guide-android-315360905a80 

# Rootkeys
/Users/I505797/easyriz-keystore.jks

# Build App bundle release for Playstore
- In pubspec.yaml increase version and version code e.g 1.0.0+1 to 1.0.1+2
- Run flutter pub upgrade
- In root folder run : flutter build appbundle
- Go to Alpha track in  Closed testing & Production tracks, and create a release with the bundle from build/app/outputs/bundle/release/
- After clicking next and save in upload got to Publishing overview and click "Send changes for review"

# Build for AppStore
- Open xcode go to Runner window
- Increase version and version code e.g 1.0.0 to 1.0.1 and 1 -> 2 and do flutter run
- In Product menu, click Archive. 
- If build is successful, then in Go to Archive and distribute app to AppStore
- The following error is often seen after the distribute is completed "The archive did not include a dSYM for the objective_c.framework with the UUIDs [EB171C7D-AB1A-3FAD-B0E5-6276F0469D26]. Ensure that the archive's dSYM folder includes a DWARF file for objective_c.framework with the expected UUIDs."
- Go to App Store Connect and check the status in TestFlight section.
- When processing done, go back to distribution add the version for new release and also complete the export compliance form.