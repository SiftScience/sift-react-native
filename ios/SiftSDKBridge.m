#import "SiftSDKBridge.h"

// SwiftPM links the sift-ios package, whose public header is <Sift.h>;
// CocoaPods compiles the vendored copy. The switch is SWIFT_PACKAGE (set by
// SwiftPM) rather than __has_include: header maps expose the vendored Sift.h as
// <Sift.h> under CocoaPods, and the vendored path also resolves under SwiftPM,
// so a probe would silently pick the wrong copy.
#if defined(SWIFT_PACKAGE)
#import <Sift.h>
#else
#import "vendor/sift-ios/Sift/Sift.h"
#endif

void SiftSDKConfigure(NSString *accountId, NSString *beaconKey,
                      BOOL disallowCollectingLocationData, NSString *serverUrlFormat) {
    Sift *sift = [Sift sharedInstance];
    [sift setAccountId:accountId];
    [sift setBeaconKey:beaconKey];
    [sift setDisallowCollectingLocationData:disallowCollectingLocationData];
    if ([serverUrlFormat length] > 0) {
        [sift setServerUrlFormat:serverUrlFormat];
    }
}

void SiftSDKSetScreenTitle(NSString *title) { [[Sift sharedInstance] setScreenTitle:title]; }
void SiftSDKCollect(void) { [[Sift sharedInstance] collect]; }
void SiftSDKUpload(void) { [[Sift sharedInstance] upload]; }
void SiftSDKSetUserId(NSString *userId) { [[Sift sharedInstance] setUserId:userId]; }
void SiftSDKUnsetUserId(void) { [[Sift sharedInstance] unsetUserId]; }
void SiftSDKPause(void) { [[Sift sharedInstance] pause]; }
void SiftSDKResume(void) { [[Sift sharedInstance] resume]; }
