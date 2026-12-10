#import "SiftReactNative.h"
#import "SiftSDKBridge.h"

@implementation SiftReactNative

// The Sift SDK is a process-wide singleton, so the state that mirrors it
// outlives any single module instance (a JS reload creates a new one).
static BOOL sConfigured = NO;
static NSString *sPageName = nil;

RCT_EXPORT_MODULE()

RCT_EXPORT_METHOD(setSiftConfig:(NSString *)accountId beaconKey:(NSString *)beaconKey disallowCollectingLocationData:
(BOOL)disallowCollectingLocationData serverUrlFormat:(NSString *)serverUrlFormat) {
    SiftSDKConfigure(accountId, beaconKey, disallowCollectingLocationData, serverUrlFormat);
    NSString *pageName;
    @synchronized (SiftReactNative.class) {
        sConfigured = YES;
        pageName = sPageName;
    }
    SiftSDKSetScreenTitle(pageName);
    if (pageName) {
        SiftSDKCollect();
    }
    SiftSDKUpload();
}

RCT_EXPORT_METHOD(setUserId: (NSString *)userId) {
    SiftSDKSetUserId(userId);
}

RCT_EXPORT_METHOD(unsetUserId) {
    SiftSDKUnsetUserId();
}

RCT_EXPORT_METHOD(upload) {
    SiftSDKUpload();
}

RCT_EXPORT_METHOD(onHostPause) {
    SiftSDKPause();
}

RCT_EXPORT_METHOD(onHostResume) {
    SiftSDKResume();
}

RCT_EXPORT_METHOD(setPageName:(NSString *)pageName) {
    NSString *name = ([pageName isKindOfClass:NSString.class] && pageName.length > 0)
        ? [pageName copy]
        : nil;

    BOOL configured;
    @synchronized (SiftReactNative.class) {
        sPageName = name;
        configured = sConfigured;
    }
    if (!configured) {
        return;
    }

    SiftSDKSetScreenTitle(name);
    SiftSDKCollect();
}


- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params
{
    return std::make_shared<facebook::react::NativeSiftReactNativeSpecJSI>(params);
}

@end
