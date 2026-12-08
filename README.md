# Sift React Native SDK

React Native wrapper for Sift [iOS](https://github.com/SiftScience/sift-ios) and [Android](https://github.com/SiftScience/sift-android) SDKs

## Table of Contents

1. [Requirements](#requirements)
2. [Installation](#installation)
3. [Usage](#usage)
4. [API Reference](#api-reference)
5. [Example App](#example-app)
6. [License](#license)
7. [Support](#support)

## Requirements

- **Node.js**: 22.0.0 or higher
- **React Native**: 0.76 or higher. 0.74 and 0.75 may work but are not tested
- **React**: 18.2.0 or higher

### iOS
- **iOS**: 15.0 or higher
- **CocoaPods**: Latest version recommended. Swift Package Manager is supported on React Native 0.87 or higher, see below
- **Sift iOS SDK**: included in the package (2.2.8), no separate install

### Android
- **Sift Android SDK**: 1.4.0 or higher, which has the manual screen name API required by `setPageName`
- **Android SDK**: API level 24 (Android 7.0) or higher
- **Kotlin**: 1.9.24 or higher
- **Java**: 8 or higher

## Installation

```bash
# Using npm
npm install sift-react-native

# OR using Yarn
yarn add sift-react-native
```

### iOS Setup

No extra step. The package includes the Sift iOS SDK and compiles it as part of the `SiftReactNative` pod, so it works with and without `use_frameworks!`. Install the CocoaPods dependencies:

```bash
cd ios
pod install
cd ..
```

#### Upgrading from 1.x

Remove the `pod 'Sift'` line from your `ios/Podfile`, make sure the iOS deployment target is 15.0 or higher, and run `pod install`. If the line stays, the build fails at link time with `duplicate symbol '_OBJC_CLASS_$_Sift'` errors, because the SDK is then linked twice.

#### Staying on 1.x

Version 1.x does not include the Sift iOS SDK; add the Sift pod to your `ios/Podfile` yourself. On Xcode 27 or newer, install it from its git tag:

```ruby
pod 'Sift', :git => 'https://github.com/SiftScience/sift-ios.git', :tag => 'v2.2.8'
```

The CocoaPods trunk is read-only and stops at Sift 2.2.7, which does not build with Xcode 27. The git tag install takes the SDK straight from the sift-ios repository and does not use trunk; Sift 2.2.8 needs an iOS deployment target of 15.0 or higher. On older Xcode, `pod 'Sift', '>= 2.2.7'` resolves to 2.2.7 from trunk.

### Swift Package Manager (React Native 0.87+)

CocoaPods remains the default and is unchanged. React Native added Swift Package Manager integration as an experimental opt-in in 0.87. If your app uses it (for example after converting with `npx react-native spm add --deintegrate`, run in `ios/`), nothing else is needed: the package ships a `Package.swift` next to the podspec and React Native's SwiftPM autolinking picks it up, with no Podfile and no extra step.

Under Swift Package Manager the Sift iOS SDK is resolved from the [sift-ios](https://github.com/SiftScience/sift-ios.git) package at the same version as the CocoaPods path (2.2.8), and the SDK privacy manifest is included. The iOS deployment target is 15.0 or higher in both cases.

This was tested on React Native 0.88.2, Release and Debug builds. It was not tested on 0.87, and the integration itself is experimental in React Native. Expo apps should stay on CocoaPods for now.

### Android Setup

No additional setup required. The Android SDK will be automatically linked.

## Usage

### Basic Integration

```typescript
import React, { useEffect } from 'react';
import { Platform } from 'react-native';
import SiftReactNative from 'sift-react-native';

const App = () => {
  useEffect(() => {
    // Initialize Sift when app starts
    SiftReactNative.setSiftConfig(
      'your-account-id',
      'your-beacon-key',
      false, // Allow location collection
      Platform.OS === 'ios'
        ? 'https://api3.siftscience.com/v3/accounts/%@/mobile_events'
        : 'https://api3.siftscience.com/v3/accounts/%s/mobile_events'
    );
  }, []);

  const handleUserLogin = (userId: string) => {
    SiftReactNative.setUserId(userId);
    SiftReactNative.upload();
  };

  const handleUserLogout = () => {
    SiftReactNative.unsetUserId();
  };

  const handleScreenChange = (screenName: string) => {
    SiftReactNative.setPageName(screenName);
  };

  return (
    // Your app components
  );
};
```

## API Reference

### setSiftConfig(accountId, beaconKey, disallowLocationCollection, serverUrlFormat)

Initializes the Sift SDK with your credentials.

**Parameters:**
- `accountId` (string): Your Sift account ID
- `beaconKey` (string): Your Sift beacon key
- `disallowLocationCollection` (boolean): Set to `true` to disable location collection
- `serverUrlFormat` (string): Server URL format with a placeholder for the account ID. The placeholder differs by platform: `%@` on iOS, `%s` on Android, for example `'https://api3.siftscience.com/v3/accounts/%@/mobile_events'` on iOS. With `%s` on iOS the account ID in the URL is garbled. Pass an empty string to use the SDK's default URL

### setUserId(userId)

Sets the user ID for tracking.

**Parameters:**
- `userId` (string): The user identifier

### unsetUserId()

Clears the current user ID. Call this when a user logs out.

### upload()

Asks the SDK to send collected data. It does not force an immediate upload. On iOS each queue is sent only when its upload policy allows it, for example app state events when more than 60 seconds have passed since that queue's last upload or more than 32 events are queued. On Android the call requests a collection, which is uploaded on the SDK's normal schedule. The SDK also uploads periodically on its own.

### setPageName(pageName)

Sets the screen name attached to app state events. It stays in effect until it is changed or cleared, and the call also requests one collection, so the name is attached to an event right away; that event is uploaded on the SDK's normal schedule.

**Parameters:**
- `pageName` (string | null): The screen name to report. Pass `null` or an empty string to clear it and return to the SDK's automatic value. That automatic value differs by platform: on iOS a React Native app has none, so the field is omitted; on Android it is the class name of the React context, for example `BridgelessReactContext`

Call it once per screen change, not on every render: each call requests one collection (app state plus device properties) and nothing rate limits it. On Android, with location collection enabled, that collection is produced by the location callback, so it can be delayed or skipped. Calling it before `setSiftConfig` collects nothing; the name is remembered and applied once the SDK is configured.

## Example App

To see the SDK in action, check out the example app in the [example/](example/) directory. See the [example/README.md](example/README.md) for setup and running instructions.

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Support

For technical support and questions:

- **Documentation**: [Sift Developer Docs](https://developers.sift.com)
- **Issues**: [GitHub Issues](https://github.com/SiftScience/sift-react-native/issues)
- **Email**: support@sift.com
