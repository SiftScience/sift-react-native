#import "SiftSDKBridge.h"
#import "vendor/sift-ios/Sift/Sift.h"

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
