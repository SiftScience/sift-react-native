#import <Foundation/Foundation.h>

// Plain C entry points into the Sift iOS SDK. The SDK headers use @import,
// which Objective-C++ cannot compile without C++ modules, so only
// SiftSDKBridge.m imports them.
NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXTERN void SiftSDKConfigure(NSString *accountId, NSString *beaconKey,
                                        BOOL disallowCollectingLocationData,
                                        NSString *_Nullable serverUrlFormat);
FOUNDATION_EXTERN void SiftSDKSetScreenTitle(NSString *_Nullable title);
FOUNDATION_EXTERN void SiftSDKCollect(void);
FOUNDATION_EXTERN void SiftSDKUpload(void);
FOUNDATION_EXTERN void SiftSDKSetUserId(NSString *userId);
FOUNDATION_EXTERN void SiftSDKUnsetUserId(void);
FOUNDATION_EXTERN void SiftSDKPause(void);
FOUNDATION_EXTERN void SiftSDKResume(void);

NS_ASSUME_NONNULL_END
